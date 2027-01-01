import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../utils/app_logger.dart';
import '../utils/request_type.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/token_service.dart';



class DioClient {
  final Ref ref;
  final Dio dio;

  // One shared token so SyncCoordinator.cancel() can abort in-flight requests
  static CancelToken _cancelToken = CancelToken();

  static void cancelAll() {
    if (!_cancelToken.isCancelled) _cancelToken.cancel('Sync cancelled');
    _cancelToken = CancelToken(); // fresh token for the next sync
  }

  DioClient(this.ref, RequestType requestType)
      : dio = Dio(
    BaseOptions(
      baseUrl: dotenv.env['API_BASE_URL'] ?? '',
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
    ),
  ) {
    dio.interceptors.clear();

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          options.cancelToken ??= _cancelToken; // ADD

          AppLogger.d('➡️ REQUEST');
          AppLogger.d('URL: ${options.uri}');
          AppLogger.d('METHOD: ${options.method}');

          if (options.extra['skipAuth'] == true) {
            AppLogger.d('Skipping auth for retry');
            return handler.next(options);
          }

          final tokenManager = ref.read(tokenManagerProvider);
          final token = await tokenManager.getValidToken(requestType);

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options);
        },

        onResponse: (response, handler) {
          AppLogger.d('✅ RESPONSE');
          AppLogger.d('STATUS CODE: ${response.statusCode}');
          AppLogger.d('URL: ${response.requestOptions.uri}');
          return handler.next(response);
        },

        onError: (DioException e, handler) async {
          final request = e.requestOptions;

          AppLogger.d('❌ ERROR');
          AppLogger.d('URL: ${request.uri}');
          AppLogger.d('MESSAGE: ${e.message}');
          AppLogger.d('TYPE: ${e.type}');
          AppLogger.d('STATUS: ${e.response?.statusCode}');

          // 0. Cancelled by user: never retry
          if (e.type == DioExceptionType.cancel) {
            return handler.next(e);
          }

          // 1. 401 -> refresh token and retry ONLY ONCE
          if (e.response?.statusCode == 401 &&
              request.extra['authRetried'] != true) {
            AppLogger.d('🔄 401 detected -> refreshing token');
            request.extra['authRetried'] = true;

            try {
              final tokenManager = ref.read(tokenManagerProvider);
              final newToken = await tokenManager.getValidToken(requestType);

              if (newToken != null && newToken.isNotEmpty) {
                request.headers['Authorization'] = 'Bearer $newToken';
                AppLogger.d('🔁 Retrying request after token refresh');
                final response = await dio.fetch(request);
                return handler.resolve(response);
              }
            } catch (retryError) {
              AppLogger.d('❌ Token retry failed: $retryError');
            }
          }

          // 2. Network error -> up to 3 retries, in ONE loop (no nesting)
          if (_isRetryableError(e) && request.extra['isNetworkRetry'] != true) {
            for (var attempt = 1; attempt <= 3; attempt++) {
              if (request.cancelToken?.isCancelled ?? false) break;

              final delaySeconds = 2 * attempt;
              AppLogger.d('🔄 Network retry $attempt/3 after ${delaySeconds}s');
              await Future.delayed(Duration(seconds: delaySeconds));

              if (request.cancelToken?.isCancelled ?? false) break;

              // Tells the inner call's onError not to start its own retry loop
              request.extra['isNetworkRetry'] = true;

              try {
                final response = await dio.fetch(request);
                return handler.resolve(response);
              } catch (retryError) {
                AppLogger.d('❌ Retry $attempt failed: $retryError');
                if (retryError is DioException &&
                    !_isRetryableError(retryError)) {
                  return handler.next(retryError); // e.g. 500 or cancel: stop
                }
              }
            }
            AppLogger.d('🛑 Maximum network retries reached');
          }

          return handler.next(e);
        },
      ),
    );
  }

  bool _isRetryableError(DioException e) {
    return e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout;
  }
}

