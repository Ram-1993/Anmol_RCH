import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../utils/app_logger.dart';
import '../utils/request_type.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/token_service.dart';

class DioClient {
  final Ref ref;
  final Dio dio;

  DioClient(this.ref, RequestType requestType)
    : dio = Dio(
        BaseOptions(
          baseUrl: dotenv.env['API_BASE_URL'] ?? '',
          connectTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ),
      ) {
    dio.interceptors.clear(); // prevent multiple interceptors
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          AppLogger.d('➡️ REQUEST');
          AppLogger.d('URL: ${options.uri}');
          AppLogger.d('METHOD: ${options.method}');
          AppLogger.d('HEADERS: ${options.headers}');
          AppLogger.d('BODY: ${options.data}', tag: 'Request Body');
          // ✅ Ensure valid token
          final tokenManager = ref.read(tokenManagerProvider);
          final token = await tokenManager.getValidToken(requestType);

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          AppLogger.d('Token::: $token');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          AppLogger.d('✅ RESPONSE');
          AppLogger.d('STATUS CODE: ${response.statusCode}');
          AppLogger.d('DATA: ${response.data}');
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          AppLogger.d('❌ ERROR');
          AppLogger.d('MESSAGE: ${e.message}');
          AppLogger.d('TYPE: ${e.type}');
          AppLogger.d('RESPONSE: ${e.response}');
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
      ),
    );
  }

  // Retry helper with exponential backoff
  Future<Response?> _retryRequest(
    RequestOptions requestOptions, {
    int retries = 3,
  }) async {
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

