import 'dart:convert';
import 'package:anmol/models/get_nhm_response_pojo.dart';
import 'package:dio/dio.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/get_master_block_pojo.dart';
import '../models/get_master_block_res_pojo.dart';
import '../models/get_master_facility_pojo.dart';
import '../models/get_master_facility_res_pojo.dart';
import '../models/get_nhm_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/common_dialog_box.dart';

class MasterBlockService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;
  String? errorMessage;

  MasterBlockService(this.dioClient, this.db);

  @override
  String get name => "HEALTH_BLOCK";

  @override
  int innerCount = 0; // HEALTH_BLOCK API has no inner loop, can be 1

  @override
  Future<void> execute(
    int startInnerIndex,
    void Function(int innerIndex) onProgress,
  ) async {
    final dat = await db.getVillageDetails1();

    if (kDebugMode) {
      print('village1: $dat');
    }
    int districtCode = dat['District_Code'] ?? 0;

    await fetchMasterBlock(districtCode);
    innerCount = 1;
    onProgress(1);
  }

  /// Fetch NHM details from API
  Future<void> fetchMasterBlock(int districtCode) async {
    final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');
    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          GetMasterBlockPojo(
            stateCode: stateCode,
            districtCode: districtCode.toString(),
            healthBlockCode: '0',
            talukaCode: '0',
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
      '${dotenv.env['HEALTH_BLOCK']}',
      data: requestBody,
      options: Options(
        contentType: Headers.jsonContentType,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    // Assuming response.data['data'] is a list of NHM records
    AppLogger.d('Decrypted::DATA1 ${response.data}', tag: name);
    final decryptedResponse = AESUtil.getDecryptString(
      response.data['response'],
    );

    if (response.statusCode == 200) {
      if (kDebugMode) {
        try {
          db.insertServerResponse(
            url: dotenv.env['API_BASE_URL']! + dotenv.env['HEALTH_BLOCK']!,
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

      final jsonData = jsonDecode(decryptedResponse);

      AppLogger.d('Decrypted::jsonData $jsonData', tag: name);

      final getMasterBlockResponsePojo = GetMasterBlockResPojo.fromJson(
        jsonData,
      );

      AppLogger.d('Decrypted::test $getMasterBlockResponsePojo', tag: name);

      if (getMasterBlockResponsePojo.statusCode == '101') {
        try {
          if (getMasterBlockResponsePojo.data.isNotEmpty) {
            db.deleteMasterBlock();
          }
          for (final detail in getMasterBlockResponsePojo.data) {
            final facilityDetail = Block(
              districtId: districtCode,
              talukaId: detail.talukaId,
              healthBlockId: detail.healthBlockId,
              healthBlockName: detail.healthBlockName,
              mddsCode: detail.mddsCode,
            );
            // ✅ Use a transaction for safety
            await db.transaction(() async {
              await db.insertMasterBlock(facilityDetail);
            });
          }
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing NHM details: $e');
            print('stack: $stack');
          }
        }
      } else {
        errorMessage = getMasterBlockResponsePojo.message;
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
  }
}
