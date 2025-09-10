import 'dart:convert';

import 'package:dio/dio.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';

import '../models/get_village_wise_record_pojo.dart';
import '../models/get_village_wise_record_res_pojo.dart';

import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/common_dialog_box.dart';

class GetVillageWiseRecordsService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;
  List<String> allSubCenterCodeListWithZero = [];
  List<String> allVillageHealthFacilityCode = [];

  GetVillageWiseRecordsService(this.dioClient, this.db);

  @override
  String get name => "GET_VILLAGEWISE_RECORD";

  String? errorMessage = '';

  @override
  int innerCount = 0; // NHM API has no inner loop, can be 1

  @override
  Future<void> execute(
    int startInnerIndex,
    void Function(int innerIndex) onProgress,
  ) async {
    AppLogger.e('execute:',tag: name);

    final dat = await db.getDistrictCodeAndHealthBlockCode();

    if (kDebugMode) {
      print('village:getDistrictCodeAndHealthBlockCode $dat');
    }
    int healthBlockCode = dat['HealthBlockCode'] ?? 0;
    int districtCode = dat['DistrictCode'] ?? 0;

    final villageData = await getAllVillageList();

    innerCount = villageData.length;

    final futures = <Future<void>>[];
     // less then 50 village
    for (var i = 0; i < villageData.length; i++) {
      final subCenterCode = i < allSubCenterCodeListWithZero.length
          ? allSubCenterCodeListWithZero[i]
          : 'N/A';
      final healthFacilityCode = i < allVillageHealthFacilityCode.length
          ? allVillageHealthFacilityCode[i]
          : 'N/A';

      futures.add(
        fetchVillageWiseRecordDetails(
          districtCode.toString(),
          healthBlockCode.toString(),
          healthFacilityCode,
          subCenterCode,
          villageData[i],
        ).catchError((e, stack) {
          AppLogger.e('Failed village $i: $e');
          AppLogger.e('stack: $stack');
          return null; // continue others
        }),
      );
    }

    await Future.wait(futures);

    /*more then 50 villages*/
    // const batchSize = 5;
    // for (var i = 0; i < villageData.length; i += batchSize) {
    //   final batch = villageData.skip(i).take(batchSize).toList();
    //
    //   final futures = <Future<void>>[];
    //   for (var j = 0; j < batch.length; j++) {
    //     final idx = i + j;
    //     final subCenterCode = idx < allSubCenterCodeListWithZero.length
    //         ? allSubCenterCodeListWithZero[idx]
    //         : 'N/A';
    //     final healthFacilityCode = idx < allVillageHealthFacilityCode.length
    //         ? allVillageHealthFacilityCode[idx]
    //         : 'N/A';
    //
    //     futures.add(
    //       fetchVillageWiseRecordDetails(
    //         districtCode.toString(),
    //         healthBlockCode.toString(),
    //         healthFacilityCode,
    //         subCenterCode,
    //         batch[j],
    //       ).catchError((e, stack) {
    //         AppLogger.e('Error village index $idx: $e');
    //         AppLogger.e(stack);
    //         return null;
    //       }),
    //     );
    //   }
    //
    //   await Future.wait(futures);
    //   onProgress(i + batch.length); // update progress
    // }


    /*start single single entry */
    // for (var i = 0; i < villageData.length; i++) {
    //   try {
    //     final subCenterCode = i < allSubCenterCodeListWithZero.length
    //         ? allSubCenterCodeListWithZero[i]
    //         : 'N/A';
    //     final healthFacilityCode = i < allVillageHealthFacilityCode.length
    //         ? allVillageHealthFacilityCode[i]
    //         : 'N/A';
    //
    //     await fetchVillageWiseRecordDetails(
    //       districtCode.toString(),
    //       healthBlockCode.toString(),
    //       healthFacilityCode,
    //       subCenterCode,
    //       villageData[i],
    //     );
    //
    //   } catch (e, stack) {
    //     AppLogger.e('Error in village index $i: $e');
    //     AppLogger.e('Stack: $stack');
    //     // maybe continue
    //   }
    //
    //   onProgress(i + 1); // update progress no matter what
    // }
   /*end of single single entry*/

    // for (var entry in villageData.asMap().entries) {
    //   AppLogger.e('Index:key  ${entry.key}, Value: ${entry.value}');
    //
    //   final i = entry.key;
    //   final village = entry.value;
    //
    //   final subCenterCode = (i < allSubCenterCodeListWithZero.length)
    //       ? allSubCenterCodeListWithZero[i]
    //       : 'N/A';
    //   final healthFacilityCode = (i < allVillageHealthFacilityCode.length)
    //       ? allVillageHealthFacilityCode[i]
    //       : 'N/A';
    //
    //     if (kDebugMode) {
    //       print('Index: $i');
    //       print('Index:village $village');
    //       print('VillageData[$i]: ${villageData[i]}');
    //       print('allSubCenterCodeListWithZero[$i]: $subCenterCode');
    //       print('allVillageHealthFacilityCode[$i]: $healthFacilityCode');
    //       print('--------------------------------------');
    //     }
    //
    //
    //   await fetchVillageWiseRecordDetails(
    //     districtCode.toString(),
    //     healthBlockCode.toString(),
    //     healthFacilityCode,
    //     subCenterCode,
    //     villageData[i],
    //   );
    //
    // }
    // for (int i = 0; i < villageData.length; i++) {
    //
    //   final subCenterCode = (i < allSubCenterCodeListWithZero.length)
    //       ? allSubCenterCodeListWithZero[i]
    //       : 'N/A';
    //   final healthFacilityCode = (i < allVillageHealthFacilityCode.length)
    //       ? allVillageHealthFacilityCode[i]
    //       : 'N/A';
    //
    //   // Log both index and values clearly
    //   print('Index: $i');
    //   print('VillageData[$i]: ${villageData[i]}');
    //   print('allSubCenterCodeListWithZero[$i]: $subCenterCode');
    //   print('allVillageHealthFacilityCode[$i]: $healthFacilityCode');
    //   print('--------------------------------------');
    //
    //   await fetchVillageWiseRecordDetails(
    //     districtCode.toString(),
    //     healthBlockCode.toString(),
    //     healthFacilityCode,
    //     subCenterCode,
    //     villageData[i],
    //   );
    //   onProgress(i + 1);
    //   // i++;
    // }
  }

  /// Fetch list of villages from DB or API for inner loop
  Future<List<Map<String, dynamic>>> fetchVillageList() async {
    // Example: fetch village codes from local DB
    final result = await db.select(db.villageDets).get();
    return result.map((v) => v.toJson()).toList();
  }

  /// Fetch VillageWise record details for one village
  Future<void> fetchVillageWiseRecordDetails(
    String districtCode,
    String healthBlockCode,
    String allVillageHealthFacilityCode,
    String allSubCenterCodeListWithZero,
    String villageCode,
  ) async {
    final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');
    // final villageCode = village['village_code'] ?? '';
    // final healthSubFacilityCode = village['healthsubfacility_code'] ?? '';
    // final healthFacilityCode = village['healthfacilty_code'] ?? '';
    // final healthBlockCode = village['HealthBlock_Code'] ?? '';
    // final districtCode = village['district_code'] ?? '';

    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          GetVillageWiseRecordPojo(
            anmId: anmId,
            stateCode: stateCode,
            villageCode: villageCode,
            healthSubfacilityCode: allSubCenterCodeListWithZero,
            healthFacilityCode: allVillageHealthFacilityCode.toString(),
            healthBlockCode: healthBlockCode,
            districtCode: districtCode,
          ),
        ),
      ),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    final response = await dioClient.dio.post(
      '${dotenv.env['GET_VILLAGEWISE_RECORD']}',
      data: requestBody,
      options: Options(
        contentType: Headers.jsonContentType,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );

    AppLogger.d('Decrypted::DATA4 ${response.data}',tag: name);
    final decryptedResponse = AESUtil.getDecryptString(
      response.data['response'],
    );
    AppLogger.d('Decrypted::4 $decryptedResponse',tag: name);

    if (response.statusCode == 200) {

      if(kDebugMode){
        try {
          db.insertServerResponse(
            url: dotenv.env['API_BASE_URL']! + dotenv.env['GET_VILLAGEWISE_RECORD']!,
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

      final getVillageWiseRecordResPojo = GetVillageWiseRecordResPojo.fromJson(
        jsonData,
      );

      // save into db

      if (getVillageWiseRecordResPojo.statusCode == '200') {
        try {
          final getVillageData = getVillageWiseRecordResPojo.data;

          final villageData = getVillageData!.records;
          // print('vieData details:     $villageData');

          List<String> createdOn = (villageData!.first.createdOn?.isEmpty ?? true)
              ? [""]
              : villageData.first.createdOn!.split("T");

          List<String> updatedOn = (villageData.first.updatedOn?.isEmpty ?? true)
              ? [""]
              : villageData.first.updatedOn!.split("T");


          bool updated = await db.updateVillage(
            villageCode: villageData.first.villageCode.toString(),
            villagePopulation: villageData.first.villagePopulation.toString(),
            eligibleCouples:
                int.tryParse(villageData.first.eligibleCouples.toString()) ?? 0,
            estimatedPW:
                int.tryParse(villageData.first.estimatedPW.toString()) ?? 0,
            estimatedInfant:
                int.tryParse(villageData.first.estimatedInfant.toString()) ?? 0,
            phcLL: villageData.first.phcLL.toString(),
            phcMob: villageData.first.phcMob.toString(),
            fruName: villageData.first.fruName.toString(),
            fruLL: villageData.first.fruLL.toString(),
            fruMob: villageData.first.fruMob.toString(),
            transportLL: villageData.first.transportLL.toString(),
            transportMob: villageData.first.transportMob.toString(),
            createdBy: villageData.first.createdBy.toString(),
            createdOn: createdOn.toString(),
            updatedBy: villageData.first.updatedBy.toString(),
            updatedOn: updatedOn.toString(),
            phcName: villageData.first.phcName.toString(),
            phcAddress: villageData.first.phcAddress.toString(),
            fruAddress: villageData.first.fruAddress.toString(),
            anmCount: int.tryParse(villageData.first.anmCount.toString()) ?? 0,
            ashaCount:
                int.tryParse(villageData.first.ashaCount.toString()) ?? 0,
            awwCount: int.tryParse(villageData.first.awwCount.toString()) ?? 0,
            mpwCount: int.tryParse(villageData.first.mpwCount.toString()) ?? 0,
          );
          print('vieData details:updated     $updated');
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing Village details: $e');
            print(stack);
          }
        }
      } else {
        AppLogger.d('Decrypted::error $errorMessage',tag: name);
        errorMessage = getVillageWiseRecordResPojo.message;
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
  }

  Future<List<String>> getAllVillageList() async {
    List<String> lables1 = [];

    final result = await db.getSelectVillage();

    // Equivalent of village_code list
    // print('Index:result $result');
    for (final row in result) {
      // final data = row;
      if (kDebugMode) {
        print('Index:: ${const JsonEncoder.withIndent('  ').convert(row)}');
        // print('Index:row $row');
        // print('Index:row ${row['village_code']}');
        // print('Index:row ${row['sub_center_code']}');
        // print('Index:row ${row['HealthFacilty_Code']}');
      }
      // Assuming column names in DB are same as in your Java code
      lables1.add(row['village_code'] as String);
      // allSubCenterCodeListWithZero.add(row['sub_center_code'] as String);
      // allVillageHealthFacilityCode.add(row['HealthFacilty_Code'] as int);

      final subCode = row['sub_center_code']?.toString() ?? '';
      allSubCenterCodeListWithZero.add(subCode);

      final healthCode = row['HealthFacilty_Code']?.toString() ?? '0';
      allVillageHealthFacilityCode.add(healthCode);
    }

    if (kDebugMode) {
      print(
        'Index:lables1 ${const JsonEncoder.withIndent('  ').convert(lables1)}',
      );
      print(
        'Index:allSubCenterCodeListWithZero ${const JsonEncoder.withIndent('  ').convert(allSubCenterCodeListWithZero)}',
      );
      print(
        'Index:allVillageHealthFacilityCode ${const JsonEncoder.withIndent('  ').convert(allVillageHealthFacilityCode)}',
      );
      // print('Index:allSubCenterCodeListWithZero $allSubCenterCodeListWithZero');
      // print('Index:allVillageHealthFacilityCode $allVillageHealthFacilityCode');
    }

    return lables1;
  }

  /// Fetch NHM details from API
  // Future<void> fetchVillageWiseRecordDetails1() async {
  //   final anmId = await MySecurePreferences.readString('AnmId');
  //   final stateCode = await MySecurePreferences.readString('selectedStateCode');
  //   final timeMillis = DateTime.now().millisecondsSinceEpoch;
  //
  //   final requestBody = {
  //     'keel': AESUtil.generateInput(
  //       timeMillis.toString(),
  //       jsonEncode(
  //         GetNHMPojo(
  //           anmId: anmId,
  //           stateCode: stateCode,
  //           timeStamp: '',
  //         ).toJson(),
  //       ),
  //     ),
  //     'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
  //   };
  //
  //   dioClient.dio.options.headers = {
  //     'Content-Type': 'application/json',
  //     'Connection': 'close',
  //   };
  //   final response = await dioClient.dio.post(
  //     '${dotenv.env['GET_VILLAGEWISE_RECORD']}',
  //     data: requestBody,
  //     options: Options(
  //       contentType: Headers.jsonContentType,
  //       sendTimeout: const Duration(seconds: 60),
  //       receiveTimeout: const Duration(seconds: 60),
  //     ),
  //   );
  //   // Assuming response.data['data'] is a list of NHM records
  //   AppLogger.d('Decrypted::DATA1 ${response.data}');
  //   final decryptedResponse = AESUtil.getDecryptString(
  //     response.data['response'],
  //   );
  //   AppLogger.d('Decrypted:: $decryptedResponse');
  //
  //   final jsonData = jsonDecode(decryptedResponse);
  //
  //   try {
  //     final List<dynamic>? dataList = jsonData['data'];
  //
  //     if (dataList != null && dataList.isNotEmpty) {
  //       final json = dataList.first;
  //     } else {
  //       if (kDebugMode) {
  //         print('No VillageWiseRecord details found in API response.');
  //       }
  //     }
  //   } catch (e, stack) {
  //     if (kDebugMode) {
  //       print('Error parsing Village wise record details: $e');
  //     }
  //     if (kDebugMode) {
  //       print(stack);
  //     }
  //   }
  // }
}
