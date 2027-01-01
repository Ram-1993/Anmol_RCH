import 'dart:convert';
import 'package:anmol/models/get_nhm_response_pojo.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';


import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../models/get_nhm_pojo.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../sync/base_service.dart';
import '../utils/BaseApiHelper.dart';
import '../utils/aes_util.dart';

import '../utils/app_logger.dart';


class NhmService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;
  final BaseApiHelper apiHelper;

  String? errorMessage;

  bool _cancelled = false;

  NhmService(this.dioClient, this.db) : apiHelper = BaseApiHelper(dioClient);

  @override
  String get name => 'lb_ma_lad'.tr();

  String get tag => "GET_NHM_DETAIL";

  @override
  int innerCount = 0;

  @override
  void cancel() {
    _cancelled = true;

    AppLogger.d('🛑 $tag CANCELLED', tag: tag);
  }

  @override
  Future<void> execute(
    int startInnerIndex,
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    _cancelled = false; // see #3
    errorMessage = null; // see #2
    AppLogger.d('🚀 $tag EXECUTE START', tag: tag);
    await fetchNhmDetails(onProgress);
    AppLogger.d('🏁 $tag EXECUTE END', tag: tag);
  }

  Future<void> fetchNhmDetails(
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    AppLogger.d('════════════════════════════════════════', tag: tag);

    AppLogger.d('🚀 START API: $tag', tag: tag);

    /// STOP CHECK
    if (_cancelled) {
      AppLogger.d('🛑 Sync already cancelled before API call', tag: tag);

      throw Exception("Sync Stopped");
    }

    try {
      // =====================================================
      // READ PREFERENCES
      // =====================================================

      // Java ANMHierarchy.onPreExecute: FTD start/end time are saved first
      final ftdNow = _javaDateTime(DateTime.now());
      await MySecurePreferences.writeString('ftd_start_time', ftdNow);
      await MySecurePreferences.writeString('ftd_end_time', ftdNow);

      final anmId = await MySecurePreferences.readString('AnmId');

      final stateCode = await MySecurePreferences.readString(
        'selectedStateCode',
      );

      AppLogger.d('ANM ID: $anmId', tag: tag);

      AppLogger.d('STATE CODE: $stateCode', tag: tag);

      // =====================================================
      // CREATE REQUEST
      // =====================================================

      final timeMillis = DateTime.now().millisecondsSinceEpoch;

      final pojo = GetNHMPojo(
        anmId: anmId,
        stateCode: stateCode,
        timeStamp: '',
      );

      final jsonRequest = jsonEncode(pojo.toJson());

      AppLogger.d('REQUEST JSON: $jsonRequest', tag: tag);

      final keel = AESUtil.generateInput(timeMillis.toString(), jsonRequest);

      final deel = AESUtil.getDeelHashKey(timeMillis.toString());

      final requestBody = {'keel': keel, 'deel': deel};

      AppLogger.d('REQUEST BODY: $requestBody', tag: tag);

      final apiUrl = dotenv.env['GET_NHM_DETAIL']!;

      AppLogger.d('API URL: $apiUrl', tag: tag);

      AppLogger.d('METHOD: POST', tag: tag);

      // =====================================================
      // HEADERS
      // =====================================================

      dioClient.dio.options.headers = {
        'Content-Type': 'application/json',
      };

      AppLogger.d('HEADERS: ${dioClient.dio.options.headers}', tag: tag);

      AppLogger.d('⏱️ API CALL START TIME: ${DateTime.now()}', tag: tag);

      final stopwatch = Stopwatch()..start();

      // =====================================================
      // API CALL
      // =====================================================

      final response = await dioClient.dio.post(
        apiUrl,
        data: requestBody,
        options: Options(
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ),
      );

      stopwatch.stop();

      AppLogger.d('⏱️ API CALL END TIME: ${DateTime.now()}', tag: tag);

      AppLogger.d('⏱️ API DURATION: ${stopwatch.elapsed}', tag: tag);

      // =====================================================
      // RAW RESPONSE
      // =====================================================

      AppLogger.d('════════ RESPONSE ════════', tag: tag);
      AppLogger.d('STATUS CODE: ${response.statusCode}', tag: tag);
      AppLogger.d('STATUS MESSAGE: ${response.statusMessage}', tag: tag);
      AppLogger.d('RESPONSE HEADERS: ${response.headers}', tag: tag);
      AppLogger.d('RAW RESPONSE DATA: ${response.data}', tag: tag);
      // AppLogger.d('RESPONSE DATA TYPE: ${response.data.runtimeType}', tag: tag);
      AppLogger.d('════════ END RESPONSE ════════', tag: tag);

      /// STOP AFTER API
      if (_cancelled) {
        AppLogger.d('🛑 Sync cancelled after API response', tag: tag);
        throw Exception("Sync Stopped");
      }

      // =====================================================
      // STATUS CODE
      // =====================================================

      if (response.statusCode == 200) {
        AppLogger.d('✅ HTTP 200 received', tag: tag);

        // ---------------------------------------------------
        // CHECK RESPONSE STRUCTURE
        // ---------------------------------------------------

        if (response.data == null) {
          errorMessage = "Empty server response";
          AppLogger.d('❌ RESPONSE DATA IS NULL', tag: tag);
          throw Exception(errorMessage);
        }

        if (response.data is! Map) {
          errorMessage = "Invalid server response";
          AppLogger.d('❌ RESPONSE IS NOT MAP', tag: tag);
          throw Exception(errorMessage);
        }

        final responseValue = response.data['response'];

        AppLogger.d('ENCRYPTED RESPONSE: $responseValue', tag: tag);

        if (responseValue == null || responseValue.toString().isEmpty) {
          errorMessage = "Empty response from server";
          AppLogger.d('❌ response field is empty', tag: tag);
          throw Exception(errorMessage);
        }

        // ===================================================
        // DECRYPT RESPONSE
        // ===================================================

        AppLogger.d('🔓 Decrypting response...', tag: tag);

        final decryptedResponse = await AESUtil.decryptAsync(responseValue);

        AppLogger.d('Decrypted:: $decryptedResponse', tag: name);

        if (kDebugMode) {
          try {
            db.insertServerResponse(
              url: dotenv.env['GET_NHM_DETAIL']!,
              envelope: '',
              id: '',
              pwd: '',
              requestData: pojo.toJson().toString(),
              responseData1: decryptedResponse,
            );
          } catch (e, stack) {
            if (kDebugMode) {
              AppLogger.d('Error parsing Village: $e', tag: name);
              AppLogger.d('stack $stack', tag: name);
            }
          }
        }

        AppLogger.d('DECRYPTED RESPONSE: $decryptedResponse', tag: tag);

        if (decryptedResponse.isEmpty) {
          errorMessage = "Unable to decrypt server response";
          AppLogger.d('❌ DECRYPTED RESPONSE EMPTY', tag: tag);
          throw Exception(errorMessage);
        }

        // ===================================================
        // JSON DECODE
        // ===================================================

        final jsonData = await AESUtil.jsonDecodeAsync(decryptedResponse);

        AppLogger.d('DECODED JSON: $jsonData', tag: tag);

        // ===================================================
        // PARSE POJO
        // ===================================================

        final nhmResponsePojo = GetNhmResponsePojo.fromJson(jsonData);

        AppLogger.d('NHM STATUS CODE: ${nhmResponsePojo.statusCode}', tag: tag);

        AppLogger.d('NHM MESSAGE: ${nhmResponsePojo.message}', tag: tag);

        AppLogger.d('NHM DATA COUNT: ${nhmResponsePojo.data.length}', tag: tag);

        // ===================================================
        // API SUCCESS
        // ===================================================

        if (nhmResponsePojo.statusCode == '200') {
          final nhmDataList = nhmResponsePojo.data;

          if (nhmDataList.isEmpty) {
            errorMessage = "No NHM data found";

            AppLogger.d('⚠️ NHM DATA LIST EMPTY', tag: tag);

            throw Exception(errorMessage);
          }

          innerCount = nhmDataList.length;

          AppLogger.d('✅ NHM RECORDS: ${nhmDataList.length}', tag: tag);

          // =================================================
          // DATABASE TRANSACTION
          // =================================================

          await db.transaction(() async {
            AppLogger.d('🗑️ Clearing old ANM details', tag: tag);

            await db.clearAnmDetails();

            int index = 0;

            for (final item in nhmDataList) {
              // ---------------------------------------------
              // CANCEL CHECK
              // ---------------------------------------------

              if (_cancelled) {
                AppLogger.d(
                  '🛑 Sync cancelled at record '
                  '${index + 1}/${nhmDataList.length}',
                  tag: tag,
                );

                throw Exception("Sync Stopped");
              }

              // ---------------------------------------------
              // JAVA MESSAGE LOGIC
              // ---------------------------------------------

              if (item.message != null && item.message!.isNotEmpty) {
                errorMessage = item.message;

                AppLogger.d('❌ SERVER MESSAGE: ${item.message}', tag: tag);

                throw Exception(errorMessage);
              }

              // ---------------------------------------------
              // INSERT
              // ---------------------------------------------

              final nhmDetail = NhmDetail(
                stateCode: item.stateCode,
                StateName: item.StateName,
                districtCode: item.districtCode,
                districtNameEng: item.districtNameEng,
                District_MDDSCode: item.District_MDDSCode,
                Rural_Urban: item.Rural_Urban,
                HealthBlock_Code: item.HealthBlock_Code,
                Block_Name_E: item.Block_Name_E,
                HealthFacility_Type: item.HealthFacility_Type,
                HealthFacilty_Code: item.HealthFacilty_Code,
                PHC_NAME: item.PHC_NAME,
                Taluka_Code: item.Taluka_Code,
                Taluka_Name: item.Taluka_Name,
                HealthSubFacility_Code: item.HealthSubFacility_Code,
                SUBPHC_NAME_E: item.SUBPHC_NAME_E,
                Village_Code: item.Village_Code,
                Village_Name: item.Village_Name,
                Name: item.Name,
                Contact_No: item.Contact_No,
                Aadhaar_No: item.Aadhaar_No,
                HealthSubFacilityMapped: item.HealthSubFacilityMapped,
                TotalVillageMapped: item.TotalVillageMapped,
                type_id: item.type_id,
                message: item.message,
                HPRID: item.HPRID,
                Gender: item.Gender,
              );

              await db.insertAnmDetails(nhmDetail, anmId);

              index++;

              AppLogger.d(
                '💾 INSERTED NHM RECORD '
                '$index/${nhmDataList.length}',
                tag: tag,
              );

              if (index % 25 == 0 || index == nhmDataList.length) {
                await onProgress(index);
              }
            }
          });

          AppLogger.d('✅ ALL NHM RECORDS SAVED', tag: tag);

          // Java keeps the last saved record's values (taluka_code etc.)
          await MySecurePreferences.writeString(
            'taluka_code',
            nhmDataList.last.Taluka_Code,
          );
        } else {
          errorMessage = nhmResponsePojo.message;

          AppLogger.d('❌ NHM API ERROR', tag: tag);

          AppLogger.d('STATUS: ${nhmResponsePojo.statusCode}', tag: tag);

          AppLogger.d('MESSAGE: $errorMessage', tag: tag);

          throw Exception(errorMessage);
        }
      } else if (response.statusCode == 500 ||
          response.statusCode == 522 ||
          response.statusCode == 525) {
        errorMessage = "Facing connection issue";

        AppLogger.d('❌ SERVER/CONNECTION ERROR', tag: tag);

        AppLogger.d('STATUS CODE: ${response.statusCode}', tag: tag);

        throw Exception(errorMessage);
      } else {
        errorMessage = "Server returned status ${response.statusCode}";

        AppLogger.d('❌ UNEXPECTED HTTP STATUS', tag: tag);

        AppLogger.d('STATUS CODE: ${response.statusCode}', tag: tag);

        throw Exception(errorMessage);
      }
    } on DioException catch (e, stackTrace) {
      // =====================================================
      // DIO ERROR
      // =====================================================

      AppLogger.d('════════ DIO ERROR ════════', tag: tag);

      AppLogger.d('❌ DIO ERROR OCCURRED', tag: tag);

      AppLogger.d('TYPE: ${e.type}', tag: tag);

      AppLogger.d('MESSAGE: ${e.message}', tag: tag);

      AppLogger.d('ERROR: ${e.error}', tag: tag);

      AppLogger.d('URL: ${e.requestOptions.uri}', tag: tag);

      AppLogger.d('METHOD: ${e.requestOptions.method}', tag: tag);

      AppLogger.d('REQUEST DATA: ${e.requestOptions.data}', tag: tag);

      AppLogger.d('REQUEST HEADERS: ${e.requestOptions.headers}', tag: tag);

      AppLogger.d('STATUS CODE: ${e.response?.statusCode}', tag: tag);

      AppLogger.d('STATUS MESSAGE: ${e.response?.statusMessage}', tag: tag);

      AppLogger.d('ERROR RESPONSE DATA: ${e.response?.data}', tag: tag);

      AppLogger.d('ERROR RESPONSE HEADERS: ${e.response?.headers}', tag: tag);

      AppLogger.d('STACK TRACE: $stackTrace', tag: tag);

      AppLogger.d('════════ END DIO ERROR ════════', tag: tag);

      errorMessage = _getDioErrorMessage(e);

      await _deleteNhmOnError();

      throw Exception(errorMessage);
    } catch (e, stackTrace) {
      // =====================================================
      // GENERAL ERROR
      // =====================================================

      AppLogger.d('════════ GENERAL ERROR ════════', tag: tag);

      AppLogger.d('❌ ERROR: $e', tag: tag);

      AppLogger.d('ERROR TYPE: ${e.runtimeType}', tag: tag);

      AppLogger.d('STACK TRACE: $stackTrace', tag: tag);

      AppLogger.d('CURRENT errorMessage: $errorMessage', tag: tag);

      AppLogger.d('════════ END GENERAL ERROR ════════', tag: tag);

      // IMPORTANT:
      // Don't replace every error with "Server down".
      errorMessage = e.toString().replaceFirst('Exception: ', '');

      if (errorMessage != 'Sync Stopped') {
        await _deleteNhmOnError();
      }

      throw Exception(errorMessage);
    }

    // =======================================================
    // FINAL VALIDATION
    // =======================================================

    if (errorMessage != null && errorMessage!.isNotEmpty) {
      AppLogger.d('❌ FINAL VALIDATION ERROR: $errorMessage', tag: tag);

      await db.deleteNHMRecords();

      throw Exception(errorMessage);
    }

    // =======================================================
    // VERIFY DATABASE
    // =======================================================

    final villages = await db.getVillageDetails();

    AppLogger.d('DATABASE VILLAGE COUNT: ${villages.length}', tag: tag);

    if (villages.isNotEmpty) {
      final firstRow = villages.first;

      final anmName = firstRow.name.trim();

      final blockCode = firstRow.healthBlockCode.trim();

      AppLogger.d('ANM NAME: $anmName', tag: tag);

      AppLogger.d('BLOCK CODE: $blockCode', tag: tag);

      if (anmName.isEmpty || blockCode.isEmpty) {
        AppLogger.d('❌ INVALID NHM DATA - deleting records', tag: tag);

        await db.deleteNHMRecords();

        throw Exception("Please contact administrator");
      }
    }

    AppLogger.d('✅ $tag COMPLETED SUCCESSFULLY', tag: tag);

    AppLogger.d('════════════════════════════════════════', tag: tag);
  }

  /// Java: yyyy-MM-dd'T'HH:mm:ssZ  (Z = +0530 style offset)
  String _javaDateTime(DateTime d) {
    final off = d.timeZoneOffset;
    final sign = off.isNegative ? '-' : '+';
    final hh = off.inHours.abs().toString().padLeft(2, '0');
    final mm = (off.inMinutes.abs() % 60).toString().padLeft(2, '0');
    return "${DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(d)}$sign$hh$mm";
  }

  /// Java onPostExecute: when ANMHierarchy fails the NHM records are deleted
  Future<void> _deleteNhmOnError() async {
    try {
      await db.deleteNHMRecords();
    } catch (e) {
      AppLogger.d('deleteNHMRecords failed: $e', tag: tag);
    }
  }

  String _getDioErrorMessage(DioException e) {
    if (e.response != null) {
      return 'HTTP ${e.response?.statusCode}: '
          '${e.response?.data ?? e.message}';
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';

      case DioExceptionType.sendTimeout:
        return 'Request send timeout';

      case DioExceptionType.receiveTimeout:
        return 'Response receive timeout';

      case DioExceptionType.connectionError:
        return 'Connection error: ${e.message}';

      case DioExceptionType.badCertificate:
        return 'Bad SSL certificate';

      case DioExceptionType.cancel:
        return 'Request cancelled';

      case DioExceptionType.badResponse:
        return 'Bad response: ${e.response?.statusCode}';

      case DioExceptionType.unknown:
        return 'Network error: ${e.message}';
      // case DioExceptionType.transformTimeout:
      //   // TODO: Handle this case.
      //   throw UnimplementedError();
    }
  }
}
