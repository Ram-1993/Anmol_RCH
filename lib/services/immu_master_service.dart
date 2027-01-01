import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:anmol/models/get_nhm_response_pojo.dart';
import 'package:dio/dio.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/get_immu_master_pojo.dart';

import '../models/immu_master_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/common_dialog_box.dart';

class ImmuMasterService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;
  String? errorMessage;

  ImmuMasterService(this.dioClient, this.db);

  @override
  String get name => 'loading_immu_master_data'.tr();

  @override
  int innerCount = 0; // HEALTH_BLOCK API has no inner loop, can be 1

  @override
  Future<void> execute(
    int startInnerIndex,
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    await fetchImmuMaster();
    innerCount = 1;
    await onProgress(1);
  }

  /// Fetch NHM details from API
  Future<void> fetchImmuMaster() async {
    // final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');
    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(GetImmuMasterPojo(stateCode: stateCode).toJson()),
      ),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    dioClient.dio.options.headers = {
      'Content-Type': 'application/json',
    };
    final response = await dioClient.dio.post(
      '${dotenv.env['IMMUNIZATION']}',
      data: requestBody,
      options: Options(
        contentType: Headers.jsonContentType,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    // Assuming response.data['data'] is a list of NHM records
    AppLogger.d('Decrypted::DATA1 ${response.data}', tag: name);
    final decryptedResponse = await AESUtil.decryptAsync(
      response.data['response'],
    );

    if (response.statusCode == 200) {
      if (kDebugMode) {
        try {
          db.insertServerResponse(
            url: dotenv.env['API_BASE_URL']! + dotenv.env['IMMUNIZATION']!,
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

      AppLogger.d('Decrypted::jsonData $jsonData', tag: name);

      final getImmuMasterResponsePojo = ImmuMasterPojo.fromJson(jsonData);

      AppLogger.d('Decrypted::test $getImmuMasterResponsePojo', tag: name);

      if (getImmuMasterResponsePojo.status) {
        try {
          if (getImmuMasterResponsePojo.immunizations.isNotEmpty) {
            await db.deleteImmuMasterData();
            if (kDebugMode) {
              print("Old records deleted");
            }
          }
          for (final detail in getImmuMasterResponsePojo.immunizations) {
            final facilityDetail = Immunization(
              immuCode: detail.immuCode,
              flag: detail.flag,
              immuName: detail.immuName,
              immuOrder: detail.immuOrder,
            );
            // ✅ Use a transaction for safety
            await db.transaction(() async {
              await db.insertImmuMasterData(facilityDetail);
            });
          }
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing NHM details: $e');
            print('stack: $stack');
          }
          rethrow; // data not saved -> fail the step
        }
      } else {
        errorMessage = getImmuMasterResponsePojo.message;
        AppLogger.e('Error:Message $errorMessage', tag: name);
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
