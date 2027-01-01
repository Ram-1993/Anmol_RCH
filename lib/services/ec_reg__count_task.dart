import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/get_server_registration_count.dart';
import '../models/get_server_registration_response.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/common_class_db.dart';
import '../utils/common_dialog_box.dart';

class EcReqCountService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  EcReqCountService(this.dioClient, this.db);

  @override
  String get name => 'loading_counts'.tr();

  String? errorMessage = '';
  @override
  int innerCount = 0;

  int mode = 1; // will run from 1 → 12
  final int maxMode = 12;

  @override
  Future<void> execute(
    int startInnerIndex,
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    AppLogger.d('execute:', tag: name);
    try {
      final dat = await db.getDistrictCodeAndHealthBlockCode();
      int healthBlockCode = dat['HealthBlockCode'] ?? 0;
      int districtCode = dat['DistrictCode'] ?? 0;
      int talukaCode = dat['talukaCode'] ?? 0;

      final villageData = await getAllVillageList(db);
      innerCount = villageData.villageCodes.length * maxMode;

      // Loop from mode 1 → 12 (like AsyncTask chain in Java)
      for (mode = 1; mode <= maxMode; mode++) {
        AppLogger.d("Running mode $mode", tag: name);

        for (int i = 0; i < villageData.villageCodes.length; i++) {
          // resume: skip items already finished before the last failure
          final stepNo = ((mode - 1) * villageData.villageCodes.length) + (i + 1);
          if (stepNo <= startInnerIndex) continue;

          final subCenterCode = i < villageData.subCenterCodes.length
              ? villageData.subCenterCodes[i]
              : '0';
          final healthFacilityCode = i < villageData.healthFacilityCodes.length
              ? villageData.healthFacilityCodes[i]
              : '0';

          try {
            await fetchEcReqCountDetails(
              districtCode.toString(),
              healthBlockCode.toString(),
              healthFacilityCode,
              subCenterCode,
              villageData.villageCodes[i],
              talukaCode,
            );

            // update progress
            final currentProgress =
                ((mode - 1) * villageData.villageCodes.length) + (i + 1);
            await onProgress(currentProgress);
          } catch (e, stack) {
            AppLogger.e('❌ Error village $i mode $mode: $e');
            AppLogger.e(stack.toString());
            rethrow; // stop: never skip a failed village
          }
        }

        AppLogger.d("✅ Completed mode $mode", tag: name);
      }

      AppLogger.d("🎯 All modes completed successfully", tag: name);
    } catch (e, stack) {
      AppLogger.d('exception:outer $e', tag: name);
      AppLogger.d('stack: $stack',tag: name);

      rethrow; // fail the step so the coordinator stops and can resume
    }
    innerCount = 1;
    await onProgress(1);
  }

  /// Fetch VillageWise record details for one village
  Future<void> fetchEcReqCountDetails(
    String districtCode,
    String healthBlockCode,
    String allVillageHealthFacilityCode,
    String allSubCenterCodeListWithZero,
    String villageCode,
    int talukaCode,
  ) async {
    final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');

    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          GetServerRegistrationCount(
            anmId: anmId,
            stateCode: stateCode,
            villageCode: villageCode,
            healthFacilityCode: allVillageHealthFacilityCode.toString(),
            healthBlockCode: healthBlockCode,
            districtCode: districtCode,
            ruralUrban: 'R',
            talukaCode: talukaCode.toString(),
            healthSubFacilityCode: allSubCenterCodeListWithZero,
            mode: mode.toString(),
          ),
        ),
      ),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    try {
      final response = await dioClient.dio.post(
        '${dotenv.env['GET_SERVER_REGISTRATION_COUNT']}',
        data: requestBody,
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ),
      );

      if (response.statusCode == 200) {
        final decryptedResponse = await AESUtil.decryptAsync(
          response.data['response'],
        );
        AppLogger.d('Decrypted:: $decryptedResponse', tag: name);

        if (kDebugMode) {
          try {
            db.insertServerResponse(
              url:
                  dotenv.env['API_BASE_URL']! +
                  dotenv.env['GET_SERVER_REGISTRATION_COUNT']!,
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

        final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);
        final getServerRegistrationResponse = GetServerRegistrationResponse.fromJson(jsonData);

        if (getServerRegistrationResponse.statusCode == '200' &&
            (getServerRegistrationResponse.message).toLowerCase() == "success") {
          final villageData = getServerRegistrationResponse.data!.records;
          if (villageData.isNotEmpty) {
            final count = villageData.first.count;
            await _updateVillageDb(villageCode, count);
          }
        } else {
          errorMessage = getServerRegistrationResponse.message;
          throw Exception(errorMessage);
        }
      } else if (response.statusCode == 401) {
        // 🔑 Token expired → refresh token logic (like Java sendTokenRequest)
        CommonDialogBox.showAlertDialog(
          message: "Session expired. Please re-authenticate.",
        );
        throw Exception('401');
      } else {
        errorMessage = 'Server down';
        CommonDialogBox.showAlertDialog(message: errorMessage!);
        throw Exception(errorMessage);
      }
    } catch (e, stack) {
      AppLogger.e("❌ Exception in fetchEcReqCountDetails: $e");
      AppLogger.e(stack.toString());
      errorMessage = "Exception: $e";
      rethrow;
    }
  }

  Future<void> _updateVillageDb(String villageCode, int count) async {
    switch (mode) {
      case 1:
        await db.updateField(villageCode, 'ec_count', count);
        break;
      case 2:
        await db.updateField(villageCode, 'ec_tracking_count', count);
        break;
      case 3:
        await db.updateField(villageCode, 'pw_count', count);
        break;
      case 4:
        await db.updateField(villageCode, 'pw_medical_count', count);
        break;
      case 5:
        await db.updateField(villageCode, 'anc_count', count);
        break;
      case 6:
        await db.updateField(villageCode, 'delivery_count', count);
        break;
      case 7:
        await db.updateField(villageCode, 'pnc_count', count);
        break;
      case 8:
        await db.updateField(villageCode, 'infant_count', count);
        break;
      case 9:
        await db.updateField(villageCode, 'infant_pnc_count', count);
        break;
      case 10:
        await db.updateField(villageCode, 'child_registration_count', count);
        break;
      case 11:
        await db.updateField(villageCode, 'vaccination_count', count);
        break;
      case 12:
        await db.updateField(villageCode, 'child_medical_count', count);
        break;
    }
  }

  @override
  void cancel() {
    // TODO: implement cancel
  }
}
