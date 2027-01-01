import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:anmol/models/get_master_village_pojo.dart';
import 'package:anmol/models/get_master_village_res_pojo.dart';

import 'package:dio/dio.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart' hide Village;

import '../models/get_master_sub_facility_pojo.dart';
import '../models/get_master_sub_facility_res_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/common_dialog_box.dart';

class MasterSubCenterService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;
  String? errorMessage;

  MasterSubCenterService(this.dioClient, this.db);

  @override
  String get name => 'loading_master_data'.tr();

  @override
  int innerCount = 0; // NHM API has no inner loop, can be 1

  int restSubFacilityData = 0;

  // old sub-centres are cleared once per run (not once per facility call)
  bool _cleared = false;

  @override
  Future<void> execute(
    int startInnerIndex,
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    // NHM API usually has no inner loop, so just one call
    _cleared = false;

    final dat = await db.getVillageDetails1();

    if (kDebugMode) {
      print('village1: $dat');
    }
    int districtCode = dat['District_Code'] ?? 0;

    // Inside an async function
    final allFacilityCodeList = await db.getAllHealthFacilityCodeList(); // Future<List<String>>

    for (final facilityCode in allFacilityCodeList) {
      // do your work with facilityCode here
      // for example:
      if (kDebugMode) {
        print('Processing facility code: $facilityCode');
      }

      await fetchMasterSubCenterDetails(districtCode, facilityCode);
    }

    innerCount = 1;
    await onProgress(1);
  }

  /// Fetch NHM details from API
  Future<void> fetchMasterSubCenterDetails(
    int districtCode,
    String facilityCode,
  ) async {
    final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');
    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          GetMasterSubFacilityPojo(
            stateCode: stateCode,
            districtCode: districtCode.toString(),
            healthFacilityCode: facilityCode,
            healthSubCentreCode: '0',
            talukaCode: '0',
          ).toJson(),
        ),
      ),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    dioClient.dio.options.headers = {
      'Content-Type': 'application/json',
    };
    final response = await dioClient.dio.post(
      '${dotenv.env['HEALTH_SUBFACILITY']}',
      data: requestBody,
      options: Options(
        contentType: Headers.jsonContentType,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    // Assuming response.data['data'] is a list of NHM records
    AppLogger.d('Decrypted::DATA ${response.data}',tag: name);
    final decryptedResponse = await AESUtil.decryptAsync(
      response.data['response'],
    );

    if (response.statusCode == 200) {
      if (kDebugMode) {
        try {
          db.insertServerResponse(
            url:
                dotenv.env['API_BASE_URL']! + dotenv.env['HEALTH_SUBFACILITY']!,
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

      AppLogger.d('Decrypted:: $decryptedResponse', tag: name);

      final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);

      final getMasterSubFacilityResponsePojo =
          GetMasterSubFacilityResPojo.fromJson(jsonData);
      if (getMasterSubFacilityResponsePojo.statusCode == '101') {
        try {
          if (!_cleared &&
              getMasterSubFacilityResponsePojo.data.isNotEmpty) {
            await db.deleteMasterSubCenter(); // custom function to clear old villages
            _cleared = true;
          }

          for (final detail in getMasterSubFacilityResponsePojo.data) {
            await db.insertMasterSubCenter(
              districtCode: detail.districtId.toString(),
              healthFacilityCode: detail.healthFacilityId,
              healtSubfacilityID: detail.healthSubFacilityId,
              healthSubCentreName: detail.healthSubCentreName,
              talukaID: detail.talukaId,
              subHfrId: detail.subHfrid.isNotEmpty == true ? detail.subHfrid : '',
            );
          }
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing master sub center details: $e');
            print('Stack: subCenter $stack');
          }
          rethrow; // data not saved -> fail the step
        }
      } else {
        errorMessage = getMasterSubFacilityResponsePojo.message;
        AppLogger.e('Error:Message $errorMessage',tag: name);
        throw Exception(errorMessage ?? 'Server returned an error');
      }
    } else if (response.statusCode == 500 ||
        response.statusCode == 522 ||
        response.statusCode == 525) {
      CommonDialogBox.showAlertDialog(message: 'Facing connection issue');
      throw Exception('Facing connection issue');
    } else {
      errorMessage =
          'Server down'; // Equivalent of getString(R.string.server_down)
      CommonDialogBox.showAlertDialog(message: errorMessage!);
      throw Exception(errorMessage);
    }
  }

  @override
  void cancel() {
    // TODO: implement cancel
  }
}
