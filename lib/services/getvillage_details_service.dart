import 'dart:convert';

import 'package:dio/dio.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart' hide Value;

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/get_village_detail_response_pojo.dart' hide AshaDetail;
import '../models/get_village_details_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';

import '../utils/common_dialog_box.dart';
import 'get_anm_mapped_with_subcentre_service.dart';
import 'get_villagewise_records_service.dart';

class GetVillageDetailsService implements ConditionalService<bool> {
  final DioClient dioClient;
  final AppDatabase db;
  bool? _result;
  bool isForVersionUpdateOnly = false;

  StringBuffer villageTalukaCodeMatched = StringBuffer();
  StringBuffer VillageTalukaCodeNOtMatched = StringBuffer();

  GetVillageDetailsService(this.dioClient, this.db);

  @override
  String get name => "GET_VILLAGE_DETAILS";

  @override
  int innerCount = 0; // NHM API has no inner loop, can be 1

  String? errorMessage = '';

  @override
  bool? get result => _result;

  @override
  Future<void> execute(
    int startInnerIndex,
    void Function(int innerIndex) onProgress,
  ) async {
    // NHM API usually has no inner loop, so just one call
    _result = await fetchVillageDetails();
    AppLogger.d('D::_result $_result');
    innerCount = 1;
    onProgress(1);
  }

  /// Fetch NHM details from API
  Future<bool> fetchVillageDetails() async {
    final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');
    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          GetVillageDetailsPojo(
            anmId: anmId,
            stateId: stateCode,
            timeStamp: '',
          ).toJson(),
        ),
      ),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    dioClient.dio.options.headers = {
      'Content-Type': 'application/json',
      'Connection': 'close',
    };
    final response = await dioClient.dio.post(
      '${dotenv.env['GET_VILLAGE_DETAILS']}',
      data: requestBody,
      options: Options(
        contentType: Headers.jsonContentType,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    // Assuming response.data['data'] is a list of NHM records
    // AppLogger.d('Decrypted::DATA2 ${response.data}');
    final decryptedResponse = AESUtil.getDecryptString(
      response.data['response'],
    );

    if (response.statusCode == 200) {
      // AppLogger.d('Decrypted::villagedetials0 $decryptedResponse');
      if(kDebugMode){
        try {
          db.insertServerResponse(
            url: dotenv.env['API_BASE_URL']! + dotenv.env['GET_VILLAGE_DETAILS']!,
            envelope: '',
            id: '',
            pwd: '',
            requestData: requestBody.toString(),
            responseData1: decryptedResponse,
          );
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing Village: $e');
            print(stack);
          }
        }
      }
      final jsonData = jsonDecode(decryptedResponse);
      AppLogger.d('Decrypted::villagedetials1 $jsonData',tag: name);

      // final ashaDetails = jsonData['data']['Asha_Detail'];
      // final villageDetails = jsonData['data']['Village_Detail'];
      //
      // AppLogger.e('ashaDetails: $ashaDetails');
      // AppLogger.e('villageDetails: $villageDetails');
      //
      final getVillageDetailsResponse = GetVillageDetailResponsePojo.fromJson(jsonData);

      if (getVillageDetailsResponse.statusCode == '200') {
        try {

          final getVillageData = getVillageDetailsResponse.data;

          AppLogger.d('Decrypted::villagedetials22 $getVillageData',tag: name);
          // final ashaDetails = getVillageData!.ashaDetail;
          // final villageDetails = getVillageData.villageDetail;

          for (final villageDetails in getVillageData!.villageDetail) {
            final subCenterID = villageDetails.subCentreId;
            String tCode = villageDetails.tCode;
            final subCenterName = villageDetails.subCentreName;
            final mFacilityName = villageDetails.facilityName;
            final mHealthFacilityCode = villageDetails.healthFacilityCode;

            if (isForVersionUpdateOnly) {
              await db.updateVillageDetails(
                villageName: villageDetails.villageName,
                villageCode: villageDetails.villageCode,
                subCode: villageDetails.subCentreId,
                subName: villageDetails.subCentreName,
                facilityName: mFacilityName,
                healthFacilityCode: mHealthFacilityCode,
                talukaCode: tCode,
                blockCode: villageDetails.blockCode,
                blockName: villageDetails.blockName,
                districtCode: villageDetails.districtCode,
                districtName: villageDetails.districtName,
                stateCode: villageDetails.stateCode.toString(),
                healthFacilityType: villageDetails.healthFacilityType
                    .toString(),
              );
            } else {
              await db.insertVillageDetails(
                villageName: villageDetails.villageName,
                villageCode: villageDetails.villageCode,
                subCode: villageDetails.subCentreId,
                subName: villageDetails.subCentreName,
                facilityName: mFacilityName,
                healthFacilityCode: mHealthFacilityCode,
                talukaCode: villageDetails.tCode,
                blockCode: villageDetails.blockCode,
                blockName: villageDetails.blockName,
                districtCode: villageDetails.districtCode,
                districtName: villageDetails.districtName,
                stateCode: villageDetails.stateCode.toString(),
                healthFacilityType: villageDetails.healthFacilityType
                    .toString(),
              );
            }

            String vill_name = villageDetails.villageName;
            if (villageTalukaCodeMatched != null &&
                villageTalukaCodeMatched.toString().isEmpty) {
              villageTalukaCodeMatched.write(vill_name);
            } else {
              villageTalukaCodeMatched.write(", $vill_name");
            }
          }

          for (final ashaDetails in getVillageData.ashaDetail) {
            await db.insertAshaDetail(
              ashaDetails.villageCode,
              ashaDetails.ashaName,
              ashaDetails.ashaMob,
              ashaDetails.ashaCode,
            );
          }

          // final result = await db.getSelectVillageTest();
          // AppLogger.d('Data::result $result');
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing Village details: $e');
            print(stack);
          }
        }
      } else {
        AppLogger.d('Decrypted::error $errorMessage',tag: name);
        errorMessage = getVillageDetailsResponse.message;
      }
    } else if (response.statusCode == 500 ||
        response.statusCode == 522 ||
        response.statusCode == 525) {
      CommonDialogBox.showAlertDialog(message: 'Facing connection issue');
    } else {
      errorMessage =
          'Server down'; // Equivalent of getString(R.string.server_down)
      CommonDialogBox.showAlertDialog(message: errorMessage!);
    }

    final dat = await db.getVillageDetails1();

    if (kDebugMode) {
      print('village1: $dat');
    }
    int healthSubFacilityMapped = dat['HealthSubFacilityMapped'] ?? 0;

    return await _evaluateConditions(
      healthSubFacilityMapped: healthSubFacilityMapped,
      errorMessage: errorMessage ?? '',
      matched: villageTalukaCodeMatched.toString(),
      notMatched: VillageTalukaCodeNOtMatched.toString(),
    );
    // int healthSubFacilityMapped = dat['HealthSubFacilityMapped'] ?? 0;

    // String matched = dat['VillageTalukaCodeMatched']?.toString() ?? '';
    // String notMatched = dat['VillageTalukaCodeNOtMatched']?.toString() ?? '';

    // bool conditionOne = (healthSubFacilityMapped > 1) || ((errorMessage != null && errorMessage?.toLowerCase() == "no data found"));
    //
    // bool conditionTwo = villageTalukaCodeMatched.isEmpty;
    //
    // bool conditionThree = VillageTalukaCodeNOtMatched.isEmpty;
    //
    // _result = (conditionOne || conditionTwo || conditionThree);

    // if ((healthSubFacilityMapped > 1) ||
    //     (errorMessage!.isNotEmpty &&
    //         errorMessage?.toLowerCase() == "no data found")) {
    //   _result = true;
    // } else if (errorMessage!.isNotEmpty) {
    //   // _result = false;
    //   CommonDialogBox.showAlertDialog(message: errorMessage!);
    // } else if (villageTalukaCodeMatched.isEmpty &&
    //     VillageTalukaCodeNOtMatched.isEmpty) {
    //   _result = true;
    // } else if (villageTalukaCodeMatched.isNotEmpty ||
    //     VillageTalukaCodeNOtMatched.isNotEmpty) {
    //   if (!isForVersionUpdateOnly) {
    //     db.insertMctsVillageWithCodeZero();
    //     _result = true;
    //   } else {
    //     isForVersionUpdateOnly = false;
    //   }
    // } else if (villageTalukaCodeMatched.isEmpty &&
    //     VillageTalukaCodeNOtMatched.isNotEmpty) {
    //   // no api
    //
    //   db.deleteNHMRecord();
    //
    //   CommonDialogBox.showAlertDialog(
    //     message:
    //         "Village mapping is not correct with $VillageTalukaCodeNOtMatched. Kindly contact with admin.",
    //   );
    // } else if (villageTalukaCodeMatched.isNotEmpty &&
    //     VillageTalukaCodeNOtMatched.isNotEmpty) {
    //   await Get.dialog(
    //     AlertDialog(
    //       content: Text(
    //         "Village mapping is not correct with ${VillageTalukaCodeNOtMatched.toString()}. "
    //         "Do you want to continue with villages - ${villageTalukaCodeMatched.toString()}?",
    //       ),
    //       actions: [
    //         TextButton(
    //           child: const Text("Yes"),
    //           onPressed: () {
    //             _result = true;
    //             Get.back(); // close dialog
    //           },
    //         ),
    //         TextButton(
    //           child: const Text("No"),
    //           onPressed: () {
    //             db.deleteNHMRecord(); // implement Drift delete function
    //             _result = false;
    //             Get.back(); // close dialog
    //           },
    //         ),
    //       ],
    //     ),
    //     barrierDismissible: false, // non-cancelable
    //   );
    // } else {
    //   if (!isForVersionUpdateOnly) {
    //     db.insertMctsVillageWithCodeZero();
    //     _result = true;
    //   } else {
    //     isForVersionUpdateOnly = false;
    //   }
    // }
  }

  /// Extracted logic into a single private helper
  Future<bool> _evaluateConditions({
    required int healthSubFacilityMapped,
    required String errorMessage,
    required String matched,
    required String notMatched,
  }) async {
    final normalizedError = errorMessage.trim().toLowerCase();

    if (healthSubFacilityMapped > 1 || normalizedError == 'no data found') {
      // AppLogger.e(' if:no data found ');
      return true;
    } else if (normalizedError.isNotEmpty) {
      CommonDialogBox.showAlertDialog(message: errorMessage);
      // AppLogger.e(' if:no is not empty ');
      return false;
    } else if (matched.isEmpty && notMatched.isEmpty) {
      // AppLogger.e(' if:match ');

      if (!isForVersionUpdateOnly) {
        await db.insertMctsVillageWithCodeZero();
        return true;
      } else {
        isForVersionUpdateOnly = false;
        return true; // or whatever makes sense for version update
      }
    } else if (matched.isEmpty && notMatched.isNotEmpty) {
      // AppLogger.e(' if:match is empty ');
      await db.deleteNHMRecord();
      CommonDialogBox.showAlertDialog(
        message:
            "Village mapping is not correct with $notMatched. Kindly contact admin.",
      );
      return false;
    } else if (matched.isNotEmpty && notMatched.isNotEmpty) {
      // AppLogger.e(' if:pop up  ');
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
      return userChoice ?? false;
    }
    // fallback
    else {
      // AppLogger.e(' if:elseese ');
      if (!isForVersionUpdateOnly) {
        await db.insertMctsVillageWithCodeZero();
        return false;
      } else {
        isForVersionUpdateOnly = false;
        return false; // or whatever makes sense for version update
      }
    }
  }

  @override
  Future<List<BaseService>> nextServices() async {
    // AppLogger.e('Result:service $result');
    if (_result == true) {
      // AppLogger.e('Result: $result');
      return [GetAnmMappedWithSubCentreService(dioClient, db)];
    } else {
      return [GetVillageWiseRecordsService(dioClient, db)];
    }
  }
}
