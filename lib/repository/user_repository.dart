import 'dart:convert';

import 'package:anmol/models/request_pojo.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../db_helper/database_instance.dart';
import '../models/get_anm_auth_res_pojo.dart';
import '../models/response_decrypted.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import '../utils/request_type.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(ref);
});

class UserRepository {
  final db = DatabaseInstance.instance.db;
  final Ref ref;

  UserRepository(this.ref);

  Future<List<StateData>> getAllStates() async {
    return (db.select(db.state)..orderBy([
          (t) =>
              OrderingTerm(expression: t.stateNameEn, mode: OrderingMode.asc),
        ]))
        .get();
  }

  /// Insert a new response
  Future<int> insertResponse({
    required String url,
    required String soapaction,
    required String id,
    required String pwd,
    required String xmlData,
    required String response,
    required String syncTime,
  }) async {
    return await db
        .into(db.responseData)
        .insert(
          ResponseDataCompanion(
            url: Value(url),
            soapaction: Value(soapaction),
            id: Value(id),
            pwd: Value(pwd),
            xmlData: Value(xmlData),
            response: Value(response),
            syncTime: Value(syncTime),
          ),
        );
  }

  //getHealthProviderMobile
  Future<GetAnmAuthResPojo> getHealthProviderMobile(
    RequestPojo requestPojo,
    RequestType requestType,
  ) async {
    final dio = DioClient(ref, requestType).dio;

    try {
      final response = await dio.post(
        '${dotenv.env['GET_HEALTH_PROVIDER_MOBILE_NO']}',
        data: requestPojo.toJson(),
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ),
      );

      // Step 1: Basic response check
      if (response.statusCode == 200 &&
          response.data != null &&
          response.data.containsKey('response')) {
        final encryptedResponse = response.data['response'];

        if (encryptedResponse == null || encryptedResponse.toString().isEmpty) {
          throw Exception("Encrypted response is null or empty");
        }

        // Step 2: Decrypt
        final decryptedJsonString = AESUtil.getDecryptString(encryptedResponse);

        if (decryptedJsonString.isEmpty) {
          throw Exception("Decryption failed or returned empty data");
        }

        // Step 3: Convert decrypted JSON string into Map
        final Map<String, dynamic> responseData = jsonDecode(
          decryptedJsonString,
        );

        AppLogger.d("Decrypted Data: $responseData", tag: 'user_repository');

        if (!kReleaseMode) {
          try {
            await insertResponse(
              url: 'gethealthprovider_mobileno',
              soapaction: '',
              id: '',
              pwd: '',
              xmlData: jsonEncode(requestPojo),
              response: jsonEncode(encryptedResponse),
              syncTime: DateTime.now().toIso8601String(),
            );
          } catch (e) {
            AppLogger.d('DB insert failed: $e');
          }
        }

        // Step 4: Convert Map to GetAnmAuthResPojo
        return GetAnmAuthResPojo.fromJson(responseData);
      } else {
        throw Exception(
          "API Error: ${response.statusCode} or missing 'response' key",
        );
      }
    } catch (e) {
      throw Exception("API error: ${e.toString()}");
    }
  }

  // OTP generate
  Future<ResponseDecrypted?> generateMobileOtp(
    RequestPojo requestPojo,
    String selectedStateCode,
    RequestType requestType,
  ) async {
    final dio = DioClient(ref, requestType).dio;

    // final tokenManager = ref.read(tokenManagerProvider);
    // final token = await tokenManager.getValidToken(requestType);

    // final token = await AppUtils.getBearerToken();

    dio.options.headers = {
      // 'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
      'StateCode': selectedStateCode,
    };

    try {
      final response = await dio.post(
        '${dotenv.env['GENERATE_OTP']}',
        data: requestPojo.toJson(),
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      if (response.statusCode == 200 &&
          response.data != null &&
          response.data.containsKey('response')) {
        final encryptedResponse = response.data['response'];

        if (encryptedResponse == null || encryptedResponse.toString().isEmpty) {
          throw Exception("Encrypted response is null or empty");
        }

        // Step 2: Decrypt
        final decryptedJsonString = AESUtil.getDecryptString(encryptedResponse);

        if (decryptedJsonString.isEmpty) {
          throw Exception("Decryption failed or returned empty data");
        }

        // Step 3: Convert decrypted JSON string into Map
        final Map<String, dynamic> responseData = jsonDecode(
          decryptedJsonString,
        );

        AppLogger.d("Decrypted Data: $responseData", tag: 'user_repository');
        AppLogger.d('✅ Success: generate OTP ${response.data}');

        if (!kReleaseMode) {
          try {
            await insertResponse(
              url: 'generateotp_test',
              soapaction: '',
              id: '',
              pwd: '',
              xmlData: jsonEncode(requestPojo),
              response: jsonEncode(encryptedResponse),
              syncTime: DateTime.now().toIso8601String(),
            );
          } catch (e) {
            AppLogger.d('DB insert failed: $e');
          }
        }

        return ResponseDecrypted.fromJson(response.data);
      } else {
        AppLogger.e('❌ Error Status Code: ${response.statusCode}');
      }
    } catch (e) {
      AppLogger.e('❌ Dio Exception: $e');
    }

    return null;
  }

  //OTP verify
  Future<ResponseDecrypted?> verifyMobileOtp(
    RequestPojo requestPojo,
    String selectedStateCode,
    RequestType requestType,
  ) async {
    final dio = DioClient(ref, requestType).dio;

    dio.options.headers = {
      'Content-Type': 'application/json',
      'StateCode': selectedStateCode,
    };

    try {
      final response = await dio.post(
        '${dotenv.env['VERIFY_OTP']}',
        data: requestPojo.toJson(),
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      final responseData = response.data;
      if (response.statusCode != 200 || responseData is! Map) {
        throw Exception(
          'OTP API returned an invalid response (HTTP ${response.statusCode}).',
        );
      }

      final encryptedResponse = responseData['response'];
      if (encryptedResponse == null || encryptedResponse.toString().isEmpty) {
        throw Exception('OTP API response is missing encrypted response data.');
      }

      // Validate that the encrypted response can be decrypted and parsed.
      final decryptedJson = AESUtil.getDecryptString(
        encryptedResponse.toString(),
      );
      if (decryptedJson.isEmpty) {
        throw Exception('Unable to decrypt OTP API response.');
      }
      jsonDecode(decryptedJson);

      AppLogger.d(
        'OTP verification API response received successfully.',
        tag: 'user_repository',
      );

      if (!kReleaseMode) {
        try {
          await insertResponse(
            url: 'verifyotp_test',
            soapaction: '',
            id: '',
            pwd: '',
            xmlData: jsonEncode(requestPojo.toJson()),
            response: jsonEncode(encryptedResponse),
            syncTime: DateTime.now().toIso8601String(),
          );
        } catch (e) {
          AppLogger.e('OTP response log DB insert failed: $e');
        }
      }

      return ResponseDecrypted.fromJson(
        Map<String, dynamic>.from(responseData),
      );
    } catch (e, stackTrace) {
      AppLogger.e(
        'OTP verification API exception: $e\n$stackTrace',
        tag: 'user_repository',
      );
      // Do not convert API/network errors to null. The UI must distinguish
      // an incorrect OTP response from a genuine request failure.
      rethrow;
    }
  }

  Future<ResponseDecrypted?> performServerLogout(
    RequestPojo requestPojo,
    RequestType requestType,
  ) async {
    final dio = DioClient(ref, requestType).dio;

    dio.options.headers = {'Content-Type': 'application/json'};

    try {
      final response = await dio.post(
        '${dotenv.env['HEALTH_PROVIDER_LOGIN']}',
        data: requestPojo.toJson(),
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ),
      );

      final responseData = response.data;

      if (response.statusCode != 200 || responseData is! Map) {
        throw Exception(
          'Logout API returned an invalid response '
          '(HTTP ${response.statusCode}).',
        );
      }

      // Check encrypted response.
      final encryptedResponse = responseData['response'];

      if (encryptedResponse == null || encryptedResponse.toString().isEmpty) {
        throw Exception(
          'Logout API response is missing encrypted response data.',
        );
      }

      // Decrypt response.
      final decryptedJson = AESUtil.getDecryptString(
        encryptedResponse.toString(),
      );

      if (decryptedJson.isEmpty) {
        throw Exception('Unable to decrypt logout API response.');
      }

      final decodedJson = jsonDecode(decryptedJson);

      if (decodedJson is! Map) {
        throw Exception('Invalid decrypted logout response.');
      }

      final logoutResponse = Map<String, dynamic>.from(decodedJson);

      // Validate business response.
      if (logoutResponse['statusCode']?.toString() != '200') {
        throw Exception(
          logoutResponse['message']?.toString() ?? 'Server logout failed.',
        );
      }

      AppLogger.d(
        'Server logout API response received successfully.',
        tag: 'user_repository',
      );

      if (!kReleaseMode) {
        try {
          await insertResponse(
            url: 'healthproviderlogin',
            soapaction: '',
            id: '',
            pwd: '',
            xmlData: jsonEncode(requestPojo.toJson()),
            response: jsonEncode(encryptedResponse),
            syncTime: DateTime.now().toIso8601String(),
          );
        } catch (e) {
          AppLogger.e('Logout response log DB insert failed: $e');
        }
      }

      return ResponseDecrypted.fromJson(
        Map<String, dynamic>.from(responseData),
      );
    } catch (e, stackTrace) {
      AppLogger.e(
        'Server logout API exception: $e\n$stackTrace',
        tag: 'user_repository',
      );
      rethrow;
    }
  }
}
