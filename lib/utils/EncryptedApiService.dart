import 'dart:convert';
import 'package:dio/dio.dart';

import '../ApiClient/dio_client.dart';
import '../utils/aes_util.dart';
import '../utils/app_logger.dart';
import 'common_dialog_box.dart';


class EncryptedApiService {
  final DioClient dioClient;

  EncryptedApiService(this.dioClient);

  /// Handles encryption, API call, and decryption
  Future<Map<String, dynamic>> postEncrypted({
    required String endpoint,
    required Map<String, dynamic> body,
  }) async {
    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final encryptedBody = {
      'keel': AESUtil.generateInput(timeMillis.toString(), jsonEncode(body)),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    try {
      final response = await dioClient.dio.post(
        endpoint,
        data: encryptedBody,
        options: Options(
          contentType: Headers.jsonContentType,
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        ),
      );

      AppLogger.d('🔐 API: $endpoint');
      AppLogger.d('Response: ${response.data}');

      if (response.statusCode == 200) {
        final decrypted = AESUtil.getDecryptString(response.data['response']);
        return jsonDecode(decrypted);
      } else if ([500, 522, 525].contains(response.statusCode)) {
        CommonDialogBox.showAlertDialog(message: 'Facing connection issue');
        throw Exception('Connection issue');
      } else {
        CommonDialogBox.showAlertDialog(message: 'Server down');
        throw Exception('Server down');
      }
    } on DioException catch (e) {
      AppLogger.e('Network error: ${e.message}');
      rethrow;
    } catch (e) {
      AppLogger.e('Unknown error: $e');
      rethrow;
    }
  }
}
