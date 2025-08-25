import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../utils/request_type.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/token_service.dart';

class DioClient {
  final Ref ref;
  final Dio dio;

  DioClient(this.ref, RequestType requestType)
      : dio = Dio(BaseOptions(
    baseUrl: dotenv.env['API_BASE_URL'] ?? '',
    connectTimeout: const Duration(seconds: 60),
    receiveTimeout: const Duration(seconds: 60),
  )) {
    dio.interceptors.clear(); // prevent multiple interceptors
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // ✅ Ensure valid token
        final tokenManager = ref.read(tokenManagerProvider);
        final token = await tokenManager.getValidToken(requestType);

        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }

        return handler.next(options);
      },
      onResponse: (response, handler) {
        return handler.next(response);
      },
      onError: (DioException e, handler) async {
        // 🔹 Token expired: 401 -> refresh and retry
        if (e.response?.statusCode == 401) {
          final tokenManager = ref.read(tokenManagerProvider);
          final newToken = await tokenManager.getValidToken(requestType);
          if (newToken != null) {
            e.requestOptions.headers['Authorization'] = 'Bearer $newToken';
            try {
              final clonedResponse = await dio.fetch(e.requestOptions);
              return handler.resolve(clonedResponse);
            } catch (err) {
              return handler.next(e);
            }
          }
        }

        // 🔹 Network error -> retry with exponential backoff
        if (e.type == DioExceptionType.connectionError ||
            e.type == DioExceptionType.receiveTimeout) {
          final response = await _retryRequest(e.requestOptions, retries: 3);
          if (response != null) return handler.resolve(response);
        }

        return handler.next(e);
      },
    ));
  }

  // Retry helper with exponential backoff
  Future<Response?> _retryRequest(RequestOptions requestOptions,
      {int retries = 3}) async {
    for (int attempt = 0; attempt < retries; attempt++) {
      try {
        if (attempt > 0) {
          await Future.delayed(Duration(seconds: 2 * attempt)); // backoff
        }
        return await dio.fetch(requestOptions);
      } catch (e) {
        if (attempt == retries - 1) return null;
      }
    }
    return null;
  }
}

// class DioClient {
//   final Ref ref;
//   final Dio dio;
//
//   DioClient(this.ref, RequestType requestType)
//       : dio = Dio(BaseOptions(
//     baseUrl: dotenv.env['API_BASE_URL'] ?? '',
//     connectTimeout: const Duration(seconds: 60),
//     receiveTimeout: const Duration(seconds: 60),
//   )) {
//     dio.interceptors.add(InterceptorsWrapper(
//       onRequest: (options, handler) async {
//         final tokenManager = ref.read(tokenManagerProvider);
//         final token = await tokenManager.getValidToken(requestType);
//
//         if (token != null) {
//           options.headers['Authorization'] = 'Bearer $token';
//         }
//
//         return handler.next(options);
//       },
//       onResponse: (response, handler) => handler.next(response),
//       onError: (DioException e, handler) async {
//         // Optional: retry once if token expired (401)
//         if (e.response?.statusCode == 401) {
//           final tokenManager = ref.read(tokenManagerProvider);
//           final newToken = await tokenManager.getValidToken(requestType);
//
//           if (newToken != null) {
//             e.requestOptions.headers['Authorization'] = 'Bearer $newToken';
//             final clonedRequest = await dio.fetch(e.requestOptions);
//             return handler.resolve(clonedRequest);
//           }
//         }
//         return handler.next(e);
//       },
//     ));
//   }
// }

// class DioClient {
//   final Ref ref;
//   final Dio dio;
//
//   DioClient(this.ref, RequestType requestType)
//     : dio = Dio(
//         BaseOptions(
//           baseUrl: dotenv.env['API_BASE_URL'] ?? '',
//           connectTimeout: const Duration(seconds: 60),
//           receiveTimeout: const Duration(seconds: 60),
//         ),
//       ) {
//     dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) async {
//           AppLogger.d('➡️ REQUEST');
//           AppLogger.d('URL: ${options.uri}');
//           AppLogger.d('METHOD: ${options.method}');
//           AppLogger.d('HEADERS: ${options.headers}');
//           AppLogger.d('BODY: ${options.data}');
//
//           final tokenManager = ref.read(tokenManagerProvider);
//           final token = await tokenManager.getValidToken(null, requestType);
//           AppLogger.d('Token::: $token');
//           if (token != null) {
//             options.headers['Authorization'] = 'Bearer $token';
//           }
//           return handler.next(options);
//         },
//         onResponse: (response, handler) {
//           AppLogger.d('✅ RESPONSE');
//           AppLogger.d('STATUS CODE: ${response.statusCode}');
//           AppLogger.d('DATA: ${response.data}');
//           return handler.next(response);
//         },
//         onError: (DioException e, handler) {
//           AppLogger.d('❌ ERROR');
//           AppLogger.d('MESSAGE: ${e.message}');
//           AppLogger.d('TYPE: ${e.type}');
//           AppLogger.d('RESPONSE: ${e.response}');
//           return handler.next(e);
//         },
//       ),
//     );
//   }
//
//
// }

// class DioClient {
//   static final DioClient _instance = DioClient._internal();
//
//   late final Dio dio;
//   static int sslHandshakeAttempt = 0;
//
//   factory DioClient() {
//     return _instance;
//   }
//
//   DioClient._internal() {
//     dio = Dio(
//       BaseOptions(
//         baseUrl: dotenv.env['API_BASE_URL'] ?? '',
//         connectTimeout: const Duration(seconds: 60),
//         receiveTimeout: const Duration(seconds: 60),
//       ),
//     );
//
//     dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) async {
//           final token = await AppUtils.isFetchToken();
//           if (token != null) {
//             options.headers['Authorization'] = 'Bearer $token';
//           }
//           return handler.next(options);
//         },
//       ),
//     );
//   }
//
//   /// Used to fetch or refresh token manually
//   Future<void> requestToken({
//     required TokenHandler mTokenHandler,
//     required RequestType requestId,
//   }) async {
//     try {
//       final Dio tokenDio = Dio();
//
//       tokenDio.options.headers = {
//         'Authorization': AppUtils.getBasicAuthHeader(),
//         'Content-Type': 'application/x-www-form-urlencoded',
//       };
//
//       final response = await tokenDio.post(
//         '${dotenv.env['API_BASE_URL']}${dotenv.env['AUTH_TOKEN']}',
//         data: {"grant_type": "client_credentials", "scope": "napix"},
//         options: Options(contentType: Headers.formUrlEncodedContentType),
//       );
//
//       if (response.statusCode == 200 && response.data != null) {
//         final message = response.statusMessage?.toLowerCase() ?? '';
//         if (message.contains("ssl handshake")) {
//           _handleSSLHandshake(mTokenHandler, requestId);
//         } else {
//           final token = response.data['access_token'];
//           final expiresIn = response.data['expires_in'];
//
//           await MySecurePreferences.writeString("token", token);
//
//           final expiryTime =
//           DateTime.now().add(Duration(seconds: expiresIn));
//           await MySecurePreferences.writeString(
//             "expTime",
//             expiryTime.millisecondsSinceEpoch.toString(),
//           );
//
//           await AppUtils.setBearerToken(token);
//
//           sslHandshakeAttempt = 0;
//           mTokenHandler.onTokenReceived(token, requestId);
//         }
//       } else if ([500, 522, 525].contains(response.statusCode)) {
//         mTokenHandler.onTokenRequestFailed("Facing connection issue", requestId);
//       } else {
//         final message = response.statusMessage?.toLowerCase() ?? '';
//         if (message.contains("ssl handshake")) {
//           _handleSSLHandshake(mTokenHandler, requestId);
//         } else {
//           mTokenHandler.onTokenRequestFailed(
//             response.statusMessage ?? "Unknown error",
//             requestId,
//           );
//         }
//       }
//     } on DioException catch (e) {
//       final errorMsg = e.message ?? 'Request failed';
//
//       if (errorMsg.toLowerCase().contains('ssl handshake')) {
//         _handleSSLHandshake(mTokenHandler, requestId);
//       } else {
//         mTokenHandler.onTokenRequestFailed(errorMsg, requestId);
//       }
//     } catch (e) {
//       final errorMessage = e.toString().toLowerCase();
//       if (errorMessage.contains("ssl handshake")) {
//         _handleSSLHandshake(mTokenHandler, requestId);
//       } else {
//         mTokenHandler.onTokenRequestFailed(
//           "Token request failed: ${e.toString()}",
//           requestId,
//         );
//       }
//     }
//   }
//
//   void _handleSSLHandshake(TokenHandler mTokenHandler, RequestType requestId) {
//     if (sslHandshakeAttempt == 0) {
//       sslHandshakeAttempt = 1;
//       requestToken(mTokenHandler: mTokenHandler, requestId: requestId);
//     } else {
//       sslHandshakeAttempt = 0;
//       mTokenHandler.onTokenRequestFailed("Facing connection issue", requestId);
//     }
//   }
// }

// class DioClient {
//   final Dio dio;
//
//   DioClient()
//     : dio = Dio(
//         BaseOptions(
//           baseUrl: dotenv.env['API_BASE_URL'] ?? '',
//           connectTimeout: const Duration(seconds: 60),
//           receiveTimeout: const Duration(seconds: 60),
//         ),
//       ) {
//     dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) async {
//           final token = await AppUtils.isFetchToken();
//           if (token != null) {
//             options.headers['Authorization'] = 'Bearer $token';
//           }
//           return handler.next(options);
//         }
//       ),
//     );
//   }
//
//   Future<GetAnmAuthResPojo?> anmAuthStatus({
//     required String stateCode,
//     required String anmId,
//     required String mobile,
//   }) async {
//     try {
//       final int timeMillis = DateTime.now().millisecondsSinceEpoch;
//
//       final getAnmAuthReqPojo = GetAnmAuthReqPojo(
//         stateCode: stateCode,
//         anmId: anmId,
//         contactNo: mobile,
//       );
//
//       final String jsonPayload = jsonEncode(getAnmAuthReqPojo.toJson());
//       final String keel = AESUtil.generateInput(
//         timeMillis.toString(),
//         jsonPayload,
//       );
//       final String deel = AESUtil.getDeelHashKey(timeMillis.toString());
//       final requestPojo = RequestPojo(keel: keel, deel: deel);
//       final token = await AppUtils.getBearerToken();
//
//       dio.interceptors.clear(); // prevent multiple interceptors
//       dio.interceptors.add(
//         LogInterceptor(requestBody: true, responseBody: true),
//       );
//
//       dio.options.headers = {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       };
//
//       final response = await dio.post(
//         '${dotenv.env['GET_HEALTH_PROVIDER_MOBILE_NO']}',
//         data: requestPojo.toJson(),
//         options: Options(
//           contentType: Headers.jsonContentType,
//           sendTimeout: const Duration(seconds: 10),
//           receiveTimeout: const Duration(seconds: 10),
//         ),
//       );
//
//       if (response.statusCode == 200 && response.data.containsKey('response')) {
//         final encryptedResponse = response.data['response'];
//         final decryptedJsonString = AESUtil.getDecryptString(encryptedResponse);
//         final Map<String, dynamic> responseData = json.decode(
//           decryptedJsonString,
//         );
//
//         // if (!kReleaseMode) {
//         //   try {
//         //     await stateRepository.insertResponse(
//         //       url: 'gethealthprovider_mobileno',
//         //       soapaction: '',
//         //       id: '',
//         //       pwd: '',
//         //       xmlData: jsonEncode(requestPojo),
//         //       response: jsonEncode(encryptedResponse),
//         //       syncTime: DateTime.now().toIso8601String(),
//         //     );
//         //   } catch (e) {
//         //     AppLogger.d('DB insert failed: $e');
//         //   }
//         // }
//
//         final anmAuthPojo = GetAnmAuthResPojo.fromJson(responseData);
//         return anmAuthPojo;
//       } else {
//         throw Exception("Invalid response");
//       }
//     } on DioException catch (e) {
//       if (e.response?.statusCode == 401) {
//         final tokenManager = ApiTokenManager(
//           mTokenHandler: MyTokenHandler(),
//           requestId: RequestType.ANM_AUTH_STATUS,
//         );
//         await tokenManager.requestToken();
//       }
//       rethrow;
//     }
//   }
//
//   void handleAnmResponse(GetAnmAuthResPojo getAnmAuthResPojo) async {
//     // final status = getAnmAuthResPojo.status;
//     final statusCode = getAnmAuthResPojo.statusCode;
//     // final message = getAnmAuthResPojo.message;
//
//     if (statusCode == "101") {
//       int anmStatus = 0;
//       for (var item in getAnmAuthResPojo.data ?? []) {
//         anmStatus = item.status ?? 0;
//       }
//
//       if (anmStatus == 1) {
//         // setState(() {
//         //   status = 1; // now OTP field will appear
//         // });
//         if (await AppUtils.isFetchToken()) {
//           // await generateMobileOtp(_anmId, _mobile, 2, 0);
//         } else {
//           final tokenManager = ApiTokenManager(
//             mTokenHandler: MyTokenHandler(),
//             requestId: RequestType.ANM_AUTH_STATUS,
//           );
//
//           await tokenManager.requestToken();
//         }
//       } else {
//         // subcenterIdController.clear();
//         // mobileNoController.clear();
//
//         // showAlertDialog(context, "कृपया मान्य ANM आईडी और मोबाइल नंबर दर्ज करें"); // change message if needed
//       }
//     }
//   }
//
//
