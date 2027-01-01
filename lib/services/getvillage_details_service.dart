import 'dart:convert';

import 'package:dio/dio.dart';

import 'package:easy_localization/easy_localization.dart' show tr;
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart' hide Value;

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/get_village_detail_response_pojo.dart' hide AshaDetail;
import '../models/get_village_details_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/BaseApiHelper.dart';
import '../utils/aes_util.dart';

import 'package:intl/intl.dart';
import '../utils/app_utils.dart';
import '../utils/common_dialog_box.dart';
import 'get_anm_mapped_with_subcentre_service.dart';
import 'get_villagewise_records_service.dart';

import 'package:flutter/foundation.dart';

class GetVillageDetailsService implements ConditionalService<bool> {
  @override
  String get name => tr('lb_ma_lvd');

  final DioClient dioClient;
  final AppDatabase db;
  final BaseApiHelper apiHelper;

  bool? _result;
  bool isForVersionUpdateOnly = false;

  final StringBuffer villageTalukaCodeMatched = StringBuffer();
  final StringBuffer villageTalukaCodeNOtMatched = StringBuffer();

  GetVillageDetailsService(this.dioClient, this.db)
    : apiHelper = BaseApiHelper(dioClient);

  @override
  int innerCount = 0;

  String? errorMessage = '';

  @override
  bool? get result => _result;

  void _log(String msg) {
    if (kDebugMode) debugPrint('[GET_VILLAGE_DETAILS] $msg');
  }

  @override
  Future<void> execute(
    int startInnerIndex,
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    _result = await fetchVillageDetails(onProgress);
    // Persist the decision so a resume after app restart still knows whether
    // the urban-village step is needed (instance field is lost on restart).
    await MySecurePreferences.writeString(
      'villageUrbanNeeded',
      _result == true ? 'true' : 'false',
    );
  }

  Future<bool> fetchVillageDetails(
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    // Reset state so retry/resume on the same instance starts clean
    villageTalukaCodeMatched.clear();
    villageTalukaCodeNOtMatched.clear();
    errorMessage = '';
    innerCount = 0;

    try {
      final subCenterId = await MySecurePreferences.readString('AnmId');
      final stateId = await MySecurePreferences.readString('selectedStateCode');

      // Read once, normalise once
      final savedTaluka = (await MySecurePreferences.readString(
        'taluka_code',
      )).trim();
      _log('saved taluka_code = "$savedTaluka"');

      final timeMillis = DateTime.now().millisecondsSinceEpoch;

      final requestBody = {
        'keel': AESUtil.generateInput(
          timeMillis.toString(),
          jsonEncode(
            GetVillageDetailsPojoRequest(
              anmId: subCenterId,
              stateId: stateId,
              timeStamp: '',
            ).toJson(),
          ),
        ),
        'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
      };

      dioClient.dio.options.headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${AppUtils.getBearerToken()}',
      };

      _log('request anmId=$subCenterId stateId=$stateId');

      final response = await dioClient.dio.post(
        dotenv.env['GET_VILLAGE_DETAILS']!,
        data: requestBody,
        options: Options(
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ),
      );

      _log('status = ${response.statusCode}');

      if (response.statusCode == 200) {
        final decryptedResponse = await AESUtil.decryptAsync(
          response.data['response'],
        );
        final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);

        final getVillageDetailsResponse = GetVillageDetailResponsePojo.fromJson(
          jsonData,
        );

        _log(
          'api statusCode=${getVillageDetailsResponse.statusCode} '
          'message=${getVillageDetailsResponse.message}',
        );

        if (getVillageDetailsResponse.statusCode == '200') {
          final getVillageData = getVillageDetailsResponse.data;

          if (getVillageData == null) {
            _log('data is null');
            return false;
          }

          innerCount = getVillageData.villageDetail.length;
          _log('village count = $innerCount');

          // Skip taluka validation when nothing was saved (same as old Java)
          // Java (VillageDetails): `if (TCode.equals(taluka_code))` is commented
          // out, so every village returned by the API is treated as matched.
          // Comparing with a saved 'taluka_code' made all villages "not matched".
          const validateTaluka = false;

          await db.transaction(() async {
            int index = 0;

            for (final v in getVillageData.villageDetail) {
              final tCode = v.tCode.toString().trim();

              final isMatch = !validateTaluka || savedTaluka == tCode;

              if (isMatch) {
                if (villageTalukaCodeMatched.isNotEmpty) {
                  villageTalukaCodeMatched.write(', ');
                }
                villageTalukaCodeMatched.write(v.villageName);
              } else {
                _log(
                  'TALUKA MISMATCH saved="$savedTaluka" api="$tCode" '
                  'village=${v.villageName}',
                );
                if (villageTalukaCodeNOtMatched.isNotEmpty) {
                  villageTalukaCodeNOtMatched.write(', ');
                }
                villageTalukaCodeNOtMatched.write(v.villageName);
              }

              if (isForVersionUpdateOnly) {
                await db.updateVillageDetails(
                  villageName: v.villageName,
                  villageCode: v.villageCode,
                  subCode: v.subCentreId,
                  subName: v.subCentreName,
                  facilityName: v.facilityName,
                  healthFacilityCode: v.healthFacilityCode,
                  talukaCode: v.tCode,
                  blockCode: v.blockCode,
                  blockName: v.blockName,
                  districtCode: v.districtCode,
                  districtName: v.districtName,
                  stateCode: v.stateCode.toString(),
                  healthFacilityType: v.healthFacilityType.toString(),
                );
              } else {
                await db.insertVillageDetails(
                  villageName: v.villageName,
                  villageCode: v.villageCode,
                  subCode: v.subCentreId,
                  subName: v.subCentreName,
                  facilityName: v.facilityName,
                  healthFacilityCode: v.healthFacilityCode,
                  talukaCode: v.tCode,
                  blockCode: v.blockCode,
                  blockName: v.blockName,
                  districtCode: v.districtCode,
                  districtName: v.districtName,
                  stateCode: v.stateCode.toString(),
                  healthFacilityType: v.healthFacilityType.toString(),
                );
              }

              index++;
              await onProgress(index);
            }
          });

          await db.transaction(() async {
            for (final asha in getVillageData.ashaDetail) {
              await db.insertAshaDetail(
                villageCode: asha.villageCode,
                ashaName: asha.ashaName,
                ashaMob: asha.ashaMob,
                ashaCode: asha.ashaCode,
              );
            }
          });

          final formattedDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
          await MySecurePreferences.writeString(
            "lastHierarchySync",
            formattedDate,
          );
        } else {
          errorMessage = getVillageDetailsResponse.message;
          _log('API ERROR: $errorMessage');
        }
      } else if (response.statusCode == 500 ||
          response.statusCode == 522 ||
          response.statusCode == 525) {
        CommonDialogBox.showAlertDialog(message: 'Facing connection issue');
        throw Exception('Facing connection issue');
      } else {
        errorMessage = 'Server down';
        _log('SERVER ERROR: ${response.statusCode}');
      }

      final dat = await db.getVillageDetails1();
      final int healthSubFacilityMapped = dat['HealthSubFacilityMapped'] ?? 0;

      _log(
        'HealthSubFacilityMapped=$healthSubFacilityMapped '
        'matched="${villageTalukaCodeMatched.toString()}" '
        'notMatched="${villageTalukaCodeNOtMatched.toString()}" '
        'error="$errorMessage"',
      );

      return await _evaluateConditions(
        healthSubFacilityMapped: healthSubFacilityMapped,
        errorMessage: errorMessage ?? '',
        matched: villageTalukaCodeMatched.toString(),
        notMatched: villageTalukaCodeNOtMatched.toString(),
      );
    } catch (e, stackTrace) {
      _log('EXCEPTION: $e (${e.runtimeType})');
      if (kDebugMode) debugPrint('$stackTrace');

      if (e is DioException) {
        _log(
          'DIO type=${e.type} url=${e.requestOptions.uri} '
          'status=${e.response?.statusCode} data=${e.response?.data}',
        );
      }

      errorMessage = 'Server error';
      rethrow; // fail the step so the coordinator stops and can resume
    }
  }

  Future<bool> _evaluateConditions({
    required int healthSubFacilityMapped,
    required String errorMessage,
    required String matched,
    required String notMatched,
  }) async {
    final normalizedError = errorMessage.trim().toLowerCase();

    if (healthSubFacilityMapped > 1 || normalizedError == 'no data found') {
      return true;
    }

    if (normalizedError.isNotEmpty) {
      CommonDialogBox.showAlertDialog(message: errorMessage);
      throw Exception(errorMessage);
    }

    if (matched.isEmpty && notMatched.isEmpty) {
      if (!isForVersionUpdateOnly) {
        await db.insertMctsVillageWithCodeZero();
      } else {
        isForVersionUpdateOnly = false;
      }
      return true;
    }

    if (matched.isEmpty && notMatched.isNotEmpty) {
      await db.deleteNHMRecord();
      CommonDialogBox.showAlertDialog(
        message:
            'Village mapping is not correct with $notMatched. Kindly contact admin.',
      );
      throw Exception('Village mapping is not correct with $notMatched');
    }

    if (matched.isNotEmpty && notMatched.isNotEmpty) {
      final userChoice = await Get.dialog<bool>(
        AlertDialog(
          content: Text(
            "Village mapping is not correct with $notMatched.\n"
            "Do you want to continue with villages - $matched?",
          ),
          actions: [
            TextButton(
              child: const Text("Yes"),
              onPressed: () => Get.back(result: true),
            ),
            TextButton(
              child: const Text("No"),
              onPressed: () async {
                await db.deleteNHMRecord();
                Get.back(result: false);
              },
            ),
          ],
        ),
        barrierDismissible: false,
      );

      if (userChoice != true) {
        throw Exception('Village mapping not accepted by user');
      }
      return true;
    }

    // matched non-empty, notMatched empty -> normal success path
    if (!isForVersionUpdateOnly) {
      await db.insertMctsVillageWithCodeZero();
    } else {
      isForVersionUpdateOnly = false;
    }
    return false;
  }

  @override
  Future<List<BaseService>> nextServices() async {
    if (_result == true) {
      return [GetAnmMappedWithSubCentreService(dioClient, db)];
    } else {
      return [GetVillageWiseRecordsService(dioClient, db)];
    }
  }

  @override
  void cancel() {}
}

// class GetVillageDetailsService implements ConditionalService<bool> {
//
//   @override
//   // String get name => "GET_VILLAGE_DETAILS";
//   String get name => "Loading Village Details";
//
//   final DioClient dioClient;
//   final AppDatabase db;
//
//   bool? _result;
//   bool isForVersionUpdateOnly = false;
//
//   StringBuffer villageTalukaCodeMatched = StringBuffer();
//   StringBuffer villageTalukaCodeNOtMatched = StringBuffer();
//
//   final BaseApiHelper apiHelper;
//
//   GetVillageDetailsService(this.dioClient, this.db)
//       : apiHelper = BaseApiHelper(dioClient);
//
//
//
//   @override
//   int innerCount = 0;
//
//   String? errorMessage = '';
//
//   @override
//   bool? get result => _result;
//
//   @override
//   Future<void> execute(
//       int startInnerIndex,
//       Future<void> Function(int innerIndex) onProgress,
//       ) async {
//     _result = await fetchVillageDetails(onProgress);
//   }
//
//   Future<bool> fetchVillageDetails(
//       Future<void> Function(int innerIndex) onProgress) async {
//     try {
//       final subCenterId = await MySecurePreferences.readString('AnmId');
//       final stateId = await MySecurePreferences.readString('selectedStateCode');
//
//       final timeMillis = DateTime.now().millisecondsSinceEpoch;
//
//       final requestBody = {
//         'keel': AESUtil.generateInput(
//           timeMillis.toString(),
//           jsonEncode(
//             GetVillageDetailsPojoRequest(
//               anmId: subCenterId,
//               stateId: stateId,
//               timeStamp: '',
//             ).toJson(),
//           ),
//         ),
//         'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
//       };
//
//       dioClient.dio.options.headers = {
//         'Content-Type': 'application/json',
////         'Authorization': 'Bearer ${AppUtils.getBearerToken()}',
//       };
//
//       final response = await dioClient.dio.post(
//         dotenv.env['GET_VILLAGE_DETAILS']!,
//         data: requestBody,
//         options: Options(
//           sendTimeout: const Duration(seconds: 60),
//           receiveTimeout: const Duration(seconds: 60),
//         ),
//       );
//
//       if (response.statusCode == 200) {
//         final decryptedResponse =
//         await AESUtil.decryptAsync(response.data['response']);
//
//         final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);
//
//         final getVillageDetailsResponse =
//         GetVillageDetailResponsePojo.fromJson(jsonData);
//
//         if (getVillageDetailsResponse.statusCode == '200') {
//           final getVillageData = getVillageDetailsResponse.data;
//
//           if (getVillageData == null) return false;
//
//           innerCount = getVillageData.villageDetail.length;
//
//           /// Village insert transaction
//           await db.transaction(() async {
//             int index = 0;
//
//             for (final villageDetails in getVillageData.villageDetail) {
//               final subCenterID = villageDetails.subCentreId;
//               final tCode = villageDetails.tCode;
//               final subCenterName = villageDetails.subCentreName;
//               final mFacilityName = villageDetails.facilityName;
//               final mHealthFacilityCode = villageDetails.healthFacilityCode;
//
//               /// Taluka matching logic
//               final talukaCode =
//               await MySecurePreferences.readString('taluka_code');
//
//               if (talukaCode != null && talukaCode == tCode) {
//                 if (villageTalukaCodeMatched.isEmpty) {
//                   villageTalukaCodeMatched.write(villageDetails.villageName);
//                 } else {
//                   villageTalukaCodeMatched.write(
//                       ", ${villageDetails.villageName}");
//                 }
//               } else {
//                 if (villageTalukaCodeNOtMatched.isEmpty) {
//                   villageTalukaCodeNOtMatched.write(villageDetails.villageName);
//                 } else {
//                   villageTalukaCodeNOtMatched.write(
//                       ", ${villageDetails.villageName}");
//                 }
//               }
//
//               if (isForVersionUpdateOnly) {
//                 await db.updateVillageDetails(
//                   villageName: villageDetails.villageName,
//                   villageCode: villageDetails.villageCode,
//                   subCode: subCenterID,
//                   subName: subCenterName,
//                   facilityName: mFacilityName,
//                   healthFacilityCode: mHealthFacilityCode,
//                   talukaCode: tCode,
//                   blockCode: villageDetails.blockCode,
//                   blockName: villageDetails.blockName,
//                   districtCode: villageDetails.districtCode,
//                   districtName: villageDetails.districtName,
//                   stateCode: villageDetails.stateCode.toString(),
//                   healthFacilityType:
//                   villageDetails.healthFacilityType.toString(),
//                 );
//               } else {
//                 await db.insertVillageDetails(
//                   villageName: villageDetails.villageName,
//                   villageCode: villageDetails.villageCode,
//                   subCode: subCenterID,
//                   subName: subCenterName,
//                   facilityName: mFacilityName,
//                   healthFacilityCode: mHealthFacilityCode,
//                   talukaCode: tCode,
//                   blockCode: villageDetails.blockCode,
//                   blockName: villageDetails.blockName,
//                   districtCode: villageDetails.districtCode,
//                   districtName: villageDetails.districtName,
//                   stateCode: villageDetails.stateCode.toString(),
//                   healthFacilityType:
//                   villageDetails.healthFacilityType.toString(),
//                 );
//               }
//
//               index++;
//               onProgress(index);
//             }
//           });
//
//           /// Insert ASHA details transaction
//           await db.transaction(() async {
//             for (final ashaDetails in getVillageData.ashaDetail) {
//               await db.insertAshaDetail(
//                 villageCode: ashaDetails.villageCode,
//                 ashaName: ashaDetails.ashaName,
//                 ashaMob: ashaDetails.ashaMob,
//                 ashaCode: ashaDetails.ashaCode,
//               );
//             }
//           });
//
//           /// Save hierarchy sync date
//           final formattedDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
//
//           await MySecurePreferences.writeString(
//               "lastHierarchySync", formattedDate);
//         } else {
//           errorMessage = getVillageDetailsResponse.message;
//         }
//       } else if (response.statusCode == 500 ||
//           response.statusCode == 522 ||
//           response.statusCode == 525) {
//         CommonDialogBox.showAlertDialog(message: 'Facing connection issue');
//       } else {
//         errorMessage = 'Server down';
//       }
//
//       final dat = await db.getVillageDetails1();
//
//       int healthSubFacilityMapped = dat['HealthSubFacilityMapped'] ?? 0;
//
//       return await _evaluateConditions(
//         healthSubFacilityMapped: healthSubFacilityMapped,
//         errorMessage: errorMessage ?? '',
//         matched: villageTalukaCodeMatched.toString(),
//         notMatched: villageTalukaCodeNOtMatched.toString(),
//       );
//     } catch (e) {
//       errorMessage = "Server error";
//       return false;
//     }
//   }
//
//   Future<bool> _evaluateConditions({
//     required int healthSubFacilityMapped,
//     required String errorMessage,
//     required String matched,
//     required String notMatched,
//   }) async {
//     final normalizedError = errorMessage.trim().toLowerCase();
//
//     if (healthSubFacilityMapped > 1 || normalizedError == 'no data found') {
//       return true;
//     } else if (normalizedError.isNotEmpty) {
//       CommonDialogBox.showAlertDialog(message: errorMessage);
//       return false;
//     } else if (matched.isEmpty && notMatched.isEmpty) {
//       if (!isForVersionUpdateOnly) {
//         await db.insertMctsVillageWithCodeZero();
//       } else {
//         isForVersionUpdateOnly = false;
//       }
//       return true;
//     } else if (matched.isEmpty && notMatched.isNotEmpty) {
//       await db.deleteNHMRecord();
//
//       CommonDialogBox.showAlertDialog(
//         message:
//         'Village mapping is not correct with $notMatched. Kindly contact admin.',
//       );
//
//       return false;
//     } else if (matched.isNotEmpty && notMatched.isNotEmpty) {
//       final userChoice = await Get.dialog<bool>(
//         AlertDialog(
//           content: Text(
//             "Village mapping is not correct with $notMatched.\n"
//                 "Do you want to continue with villages - $matched?",
//           ),
//           actions: [
//             TextButton(
//               child: const Text("Yes"),
//               onPressed: () => Get.back(result: true),
//             ),
//             TextButton(
//               child: const Text("No"),
//               onPressed: () async {
//                 await db.deleteNHMRecord();
//                 Get.back(result: false);
//               },
//             ),
//           ],
//         ),
//         barrierDismissible: false,
//       );
//
//       return userChoice ?? false;
//     } else {
//       if (!isForVersionUpdateOnly) {
//         await db.insertMctsVillageWithCodeZero();
//       } else {
//         isForVersionUpdateOnly = false;
//       }
//       return false;
//     }
//   }
//
//   @override
//   Future<List<BaseService>> nextServices() async {
//     if (_result == true) {
//       return [GetAnmMappedWithSubCentreService(dioClient, db)];   // Loading village details 2/34
//     } else {
//       return [GetVillageWiseRecordsService(dioClient, db)];    // Loading village profile  3/34
//     }
//   }
//
//   @override
//   void cancel() {}
// }

// class GetVillageDetailsService implements ConditionalService<bool> {
//   final DioClient dioClient;
//   final AppDatabase db;
//   bool? _result;
//   bool isForVersionUpdateOnly = false;
//
//   StringBuffer villageTalukaCodeMatched = StringBuffer();
//   StringBuffer villageTalukaCodeNOtMatched = StringBuffer();
//
//   final BaseApiHelper apiHelper;
//
//   GetVillageDetailsService(this.dioClient, this.db): apiHelper = BaseApiHelper(dioClient);
//
//   @override
//   String get name => "GET_VILLAGE_DETAILS";
//
//   @override
//   int innerCount = 0; // NHM API has no inner loop, can be 1
//
//   String? errorMessage = '';
//
//   @override
//   bool? get result => _result;
//
//   @override
//   Future<void> execute(
//     int startInnerIndex,
//     Future<void> Function(int innerIndex) onProgress,
//   ) async {
//     // NHM API usually has no inner loop, so just one call
//     _result = await fetchVillageDetails();
//     AppLogger.d('D::_result $_result');
//     innerCount = 1;
//     await onProgress(1);
//   }
//
//   /// Fetch NHM details from API
//   Future<bool> fetchVillageDetails() async {
//     final anmId = await MySecurePreferences.readString('AnmId');
//     final stateId = await MySecurePreferences.readString('selectedStateCode');
//     final timeMillis = DateTime.now().millisecondsSinceEpoch;
//
//
//     final requestBody = {
//       'keel': AESUtil.generateInput(
//         timeMillis.toString(),
//         jsonEncode(
//           GetVillageDetailsPojoRequest(anmId: anmId, stateId: stateId, timeStamp: '').toJson()),
//       ),
//       'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
//     };
//
//     AppLogger.d('Decrypted::DAT_AAA ${GetVillageDetailsPojoRequest(
//         anmId: anmId,
//         stateId: stateId,
//         timeStamp: '').toJson()}', tag: 'request_test');
//
//     dioClient.dio.options.headers = {
//       'Content-Type': 'application/json',
////     };
//     final response = await dioClient.dio.post(
//       '${dotenv.env['GET_VILLAGE_DETAILS']}',
//       data: requestBody,
//       options: Options(
//         contentType: Headers.jsonContentType,
//         sendTimeout: const Duration(seconds: 60),
//         receiveTimeout: const Duration(seconds: 60),
//       ),
//     );
//     // Assuming response.data['data'] is a list of NHM records
//     AppLogger.d('Decrypted::DATA2 ${response.data}');
//     final decryptedResponse = await AESUtil.decryptAsync(
//       response.data['response'],
//     );
//
//     if (response.statusCode == 200) {
//       AppLogger.d('Decrypted::villagedetials0 $decryptedResponse');
//       if (kDebugMode) {
//         try {
//           db.insertServerResponse(
//             url:
//                 dotenv.env['API_BASE_URL']! +
//                 dotenv.env['GET_VILLAGE_DETAILS']!,
//             envelope: '',
//             id: '',
//             pwd: '',
//             requestData: requestBody.toString(),
//             responseData1: decryptedResponse,
//           );
//         } catch (e, stack) {
//           if (kDebugMode) {
//             print('Error parsing Village: $e');
//             print(stack);
//           }
//         }
//       }
//       final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);
//       AppLogger.d('Decrypted::villagedetials1 $jsonData', tag: name);
//
//       final getVillageDetailsResponse = GetVillageDetailResponsePojo.fromJson(jsonData);
//
//       if (getVillageDetailsResponse.statusCode == '200') {
//         try {
//           final getVillageData = getVillageDetailsResponse.data;
//
//           AppLogger.d('Decrypted::villagedetials22 $getVillageData', tag: name);
//
//           for (final villageDetails in getVillageData!.villageDetail) {
//             final subCenterID = villageDetails.subCentreId;
//             String tCode = villageDetails.tCode;
//             final subCenterName = villageDetails.subCentreName;
//             final mFacilityName = villageDetails.facilityName;
//             final mHealthFacilityCode = villageDetails.healthFacilityCode;
//
//             if (isForVersionUpdateOnly) {
//               await db.updateVillageDetails(
//                 villageName: villageDetails.villageName,
//                 villageCode: villageDetails.villageCode,
//                 subCode: villageDetails.subCentreId,
//                 subName: villageDetails.subCentreName,
//                 facilityName: mFacilityName,
//                 healthFacilityCode: mHealthFacilityCode,
//                 talukaCode: tCode,
//                 blockCode: villageDetails.blockCode,
//                 blockName: villageDetails.blockName,
//                 districtCode: villageDetails.districtCode,
//                 districtName: villageDetails.districtName,
//                 stateCode: villageDetails.stateCode.toString(),
//                 healthFacilityType: villageDetails.healthFacilityType
//                     .toString(),
//               );
//             } else {
//               await db.insertVillageDetails(
//                 villageName: villageDetails.villageName,
//                 villageCode: villageDetails.villageCode,
//                 subCode: villageDetails.subCentreId,
//                 subName: villageDetails.subCentreName,
//                 facilityName: mFacilityName,
//                 healthFacilityCode: mHealthFacilityCode,
//                 talukaCode: villageDetails.tCode,
//                 blockCode: villageDetails.blockCode,
//                 blockName: villageDetails.blockName,
//                 districtCode: villageDetails.districtCode,
//                 districtName: villageDetails.districtName,
//                 stateCode: villageDetails.stateCode.toString(),
//                 healthFacilityType: villageDetails.healthFacilityType
//                     .toString(),
//               );
//             }
//
//             String villName = villageDetails.villageName;
//             if (villageTalukaCodeMatched != null &&
//                 villageTalukaCodeMatched.toString().isEmpty) {
//               villageTalukaCodeMatched.write(villName);
//             } else {
//               villageTalukaCodeMatched.write(", $villName");
//             }
//           }
//
//           for (final ashaDetails in getVillageData.ashaDetail) {
//             await db.insertAshaDetail(
//               ashaDetails.villageCode,
//               ashaDetails.ashaName,
//               ashaDetails.ashaMob,
//               ashaDetails.ashaCode,
//             );
//           }
//
//           // final result = await db.getSelectVillageTest();
//           // AppLogger.d('Data::result $result');
//         } catch (e, stack) {
//           if (kDebugMode) {
//             print('Error parsing Village details: $e');
//             print(stack);
//           }
//         }
//       } else {
//         AppLogger.d('Decrypted::error $errorMessage', tag: name);
//         errorMessage = getVillageDetailsResponse.message;
//       }
//     } else if (response.statusCode == 500 ||
//         response.statusCode == 522 ||
//         response.statusCode == 525) {
//       CommonDialogBox.showAlertDialog(message: 'Facing connection issue');
//     } else {
//       errorMessage =
//           'Server down'; // Equivalent of getString(R.string.server_down)
//       CommonDialogBox.showAlertDialog(message: errorMessage!);
//     }
//
//     final dat = await db.getVillageDetails1();
//
//     if (kDebugMode) {
//       print('village1: $dat');
//     }
//     int healthSubFacilityMapped = dat['HealthSubFacilityMapped'] ?? 0;
//
//     return await _evaluateConditions(
//       healthSubFacilityMapped: healthSubFacilityMapped,
//       errorMessage: errorMessage ?? '',
//       matched: villageTalukaCodeMatched.toString(),
//       notMatched: villageTalukaCodeNOtMatched.toString(),
//     );
//
//   }
//
//   /// Extracted logic into a single private helper
//   Future<bool> _evaluateConditions({
//     required int healthSubFacilityMapped,
//     required String errorMessage,
//     required String matched,
//     required String notMatched,
//   }) async {
//     final normalizedError = errorMessage.trim().toLowerCase();
//
//     if (healthSubFacilityMapped > 1 || normalizedError == 'no data found') {
//       // AppLogger.e(' if:no data found ');
//       return true;
//     } else if (normalizedError.isNotEmpty) {
//       CommonDialogBox.showAlertDialog(message: errorMessage);
//       // AppLogger.e(' if:no is not empty ');
//       return false;
//     } else if (matched.isEmpty && notMatched.isEmpty) {
//       // AppLogger.e(' if:match ');
//
//       if (!isForVersionUpdateOnly) {
//         await db.insertMctsVillageWithCodeZero();
//         return true;
//       } else {
//         isForVersionUpdateOnly = false;
//         return true; // or whatever makes sense for version update
//       }
//     } else if (matched.isEmpty && notMatched.isNotEmpty) {
//       // AppLogger.e(' if:match is empty ');
//       await db.deleteNHMRecord();
//       CommonDialogBox.showAlertDialog(
//         message: 'Village mapping is not correct with $notMatched. Kindly contact admin.',
//       );
//       return false;
//     } else if (matched.isNotEmpty && notMatched.isNotEmpty) {
//       // AppLogger.e(' if:pop up  ');
//       final userChoice = await Get.dialog<bool>(
//         AlertDialog(
//           content: Text(
//             "Village mapping is not correct with $notMatched.\n"
//             "Do you want to continue with villages - $matched?",
//           ),
//           actions: [
//             TextButton(
//               child: const Text("Yes"),
//               onPressed: () => Get.back(result: true),
//             ),
//             TextButton(
//               child: const Text("No"),
//               onPressed: () async {
//                 await db.deleteNHMRecord();
//                 Get.back(result: false);
//               },
//             ),
//           ],
//         ),
//         barrierDismissible: false,
//       );
//       return userChoice ?? false;
//     }
//     // fallback
//     else {
//       // AppLogger.e(' if:elseese ');
//       if (!isForVersionUpdateOnly) {
//         await db.insertMctsVillageWithCodeZero();
//         return false;
//       } else {
//         isForVersionUpdateOnly = false;
//         return false; // or whatever makes sense for version update
//       }
//     }
//   }
//
//   @override
//   Future<List<BaseService>> nextServices() async {
//     // AppLogger.e('Result:service $result');
//     if (_result == true) {
//       // AppLogger.e('Result: $result');
//       return [GetAnmMappedWithSubCentreService(dioClient, db)];
//     } else {
//       return [GetVillageWiseRecordsService(dioClient, db)];
//     }
//   }
//
//   @override
//   void cancel() {
//     // TODO: implement cancel
//   }
// }
