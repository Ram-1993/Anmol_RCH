import 'dart:convert';
import 'package:dio/dio.dart';


import '../ApiClient/dio_client.dart';
import 'aes_util.dart';

class BaseApiHelper {
  final DioClient dioClient;

  BaseApiHelper(this.dioClient);

  Future<Map<String, dynamic>> postEncrypted({
    required String endpoint,
    required Map<String, dynamic> requestJson,
  }) async {
    final timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestBody = {
      'keel': AESUtil.generateInput(timeMillis.toString(), jsonEncode(requestJson)),
      'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
    };

    final response = await dioClient.dio.post(
      endpoint,
      data: requestBody,
      options: Options(
        contentType: Headers.jsonContentType,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );

    if (response.statusCode == 200) {
      final decrypted = AESUtil.getDecryptString(response.data['response']);
      return jsonDecode(decrypted);
    } else {
      throw DioException(
        requestOptions: response.requestOptions,
        error: 'Invalid status: ${response.statusCode}',
      );
    }
  }
}
