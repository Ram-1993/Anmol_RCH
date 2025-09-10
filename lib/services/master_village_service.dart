import 'dart:convert';
import 'package:anmol/models/get_master_village_pojo.dart';
import 'package:anmol/models/get_master_village_res_pojo.dart';

import 'package:dio/dio.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart' hide Village;

import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/common_dialog_box.dart';

class MasterVillageService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;
  String? errorMessage;

  MasterVillageService(this.dioClient, this.db);

  @override
  String get name => "VILLAGE";

  @override
  int innerCount = 0; // NHM API has no inner loop, can be 1

  @override
  Future<void> execute(
    int startInnerIndex,
    void Function(int innerIndex) onProgress,
  ) async {
    // NHM API usually has no inner loop, so just one call

    final dat = await db.getVillageDetails1();

    if (kDebugMode) {
      print('village1: $dat');
    }
    int districtCode = dat['District_Code'] ?? 0;

    final allSubCentersCodeList = await db.getAllSubCentersCodeList();
    if (kDebugMode) {
      print('districtCode: $districtCode');
      print('allSubCentersCodeList: $allSubCentersCodeList');
    }
    for (final entry in allSubCentersCodeList.entries) {
      final key = entry.key;
      final value = entry.value;

      if (kDebugMode) {
        print('SubCenterCode: $key, HealthFacilityCode: $value');
      }
      await fetchMasterDetails(districtCode, key, value);
    }

    innerCount = 1;
    onProgress(1);
  }

  /// Fetch NHM details from API
  Future<void> fetchMasterDetails(int districtCode,
    String healthSubCentreCode,
    String healthFacilityCode,
  ) async {
    final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');
    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          GetMasterVillagePojo(
            stateCode: stateCode,
            districtCode: districtCode.toString(),
            healthFacilityCode: healthFacilityCode,
            talukaCode: '0',
            healthSubCentreCode: healthSubCentreCode,
            villageCode: '0',
            timestamp: '',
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
      '${dotenv.env['VILLAGE']}',
      data: requestBody,
      options: Options(
        contentType: Headers.jsonContentType,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    // Assuming response.data['data'] is a list of NHM records
    AppLogger.d('Decrypted::DATA ${response.data}',tag: name);
    final decryptedResponse = AESUtil.getDecryptString(
      response.data['response'],
    );

    if (response.statusCode == 200) {
      if(kDebugMode){
        try {
          db.insertServerResponse(
            url: dotenv.env['API_BASE_URL']! + dotenv.env['VILLAGE']!,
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


      AppLogger.d('Decrypted:: $decryptedResponse',tag: name);

      final jsonData = jsonDecode(decryptedResponse);

      final getMasterVillageResponsePojo = GetMasterVillageResPojo.fromJson(
        jsonData,
      );
      var restVillageData = 0;
      if (getMasterVillageResponsePojo.statusCode == '101') {
        try {
          if (restVillageData == 0 && getMasterVillageResponsePojo.data.isNotEmpty) {
            await db.deleteMasterVillage(); // custom function to clear old villages
            restVillageData++;
          }

          for (final detail in getMasterVillageResponsePojo.data) {
            await db.insertMasterVillage(
              districtCode: detail.districtId,
              talukaCode: detail.talukaId,
              healthFacilityCode: detail.healthFacilityId,
              healthSubFacilityCode: detail.healthSubFacilityId,
              villageId: detail.villageId,
              villageName: detail.villageName,
              // if required
              stateCode: detail.stateCode,
              healthFacilityType: detail.facilityType,
            );
          }
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing master details: $e');
            print(stack);
          }
        }
      } else {
        errorMessage = getMasterVillageResponsePojo.message;
        AppLogger.e('Error:Message $errorMessage', tag: name);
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

    // if (errorMessage != null && errorMessage!.isNotEmpty) {
    //   // db.deleteAllVillages();
    //   CommonDialogBox.showAlertDialog(message: errorMessage!);
    // } else {
    //   final List<AshaDetsNicData> villageDetails = await db.getVillageDetails();
    //
    //   if (villageDetails.isNotEmpty) {
    //     final firstRow = villageDetails.first;
    //     final anmName = (firstRow.name as String?)?.trim() ?? '-';
    //     final blockCode = (firstRow.healthBlockCode as String?)?.trim() ?? '';
    //
    //     if (anmName.isEmpty || blockCode.isEmpty) {
    //       CommonDialogBox.showAlertDialog(
    //         message: 'Some error message here',
    //       ); // replace with localized string
    //       await db.deleteNHMRecords();
    //     }
    //   }
    // }
  }
}
