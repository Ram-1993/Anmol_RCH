import '../ApiClient/dio_client.dart';
import '../utils/request_type.dart';


import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/app_logger.dart';

class LogoutService {
  final Ref ref;
  final RequestType requestType;

  LogoutService({
    required this.ref,
    required this.requestType,
  });

  Future<bool> performServerLogout({
    required String endpoint,
    required Map<String, dynamic> encryptedRequest,
    required bool isFetchToken,
    required String bearerToken,
    required Future<void> Function(String token) revokeAccessToken,
  }) async {
    try {
      // Use your existing DioClient and its interceptors.
      final client = DioClient(ref, requestType);

      final response = await client.dio.post(
        endpoint,
        data: encryptedRequest,
      );

      if (response.statusCode != 200) {
        throw Exception('Logout API failed');
      }

      final responseData = response.data;

      if (responseData is! Map) {
        throw Exception('Invalid logout response');
      }

      final statusCode = responseData['statusCode']?.toString();

      if (statusCode != '200') {
        throw Exception(
          responseData['message']?.toString() ??
              'Server logout failed',
        );
      }

      // Match your Java onPostExecute logic.
      if (!isFetchToken) {
        await revokeAccessToken(bearerToken);
      }

      AppLogger.d('Server logout successful');

      return true;
    } catch (e, stackTrace) {
      AppLogger.e(
        'Server logout failed: $e\n$stackTrace',
      );
      rethrow;
    }
  }
}
