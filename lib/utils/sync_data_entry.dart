import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:convert';

import '../db_helper/database_instance.dart';
import '../interface/sync_handler_interface.dart';
import 'aes_util.dart';

class SyncDataEntry {
  final BuildContext context;
  final SyncHandlerInterface syncHandlerInterface;
  final String endPoint;
  final String token;
  final String param2;
  final Map<String, dynamic> requestPojo;
  final db = DatabaseInstance.instance.db;
  late Dio dio;
  late BuildContext dialogContext;

  SyncDataEntry({
    required this.context,
    required this.syncHandlerInterface,
    required this.endPoint,
    required this.token,
    required this.param2,
    required this.requestPojo,
  }) {
    dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );
  }

  Future<void> requestData() async {
    _showLoading();

    try {
      final response = await dio.post(
        endPoint,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Content-Type": "application/json",
          },
        ),
        data: jsonEncode(requestPojo),
      );

      _dismissLoading();

      if (response.statusCode == 200) {
        String encrypted = jsonEncode({"response": response.data["response"]});

        String decryptedResponse = AESUtil.getDecryptString(encrypted);


        if (kDebugMode) {
          try {
            db.insertServerResponse(
              url: dotenv.env['API_BASE_URL']! + dotenv.env['VILLAGE']!,
              envelope: '',
              id: '',
              pwd: '',
              requestData: jsonEncode(requestPojo),
              responseData1: decryptedResponse,
            );
          } catch (e, stack) {
            if (kDebugMode) {
              print('Error parsing Village: $e');
              print(stack);
            }
          }
        }


        syncHandlerInterface.onRequestSuccess(endPoint, decryptedResponse);
      } else {
        syncHandlerInterface.onRequestFailed(
          endPoint,
          "Error ${response.statusCode}",
        );
      }
    } catch (e) {
      _dismissLoading();

      String error = e.toString();

      if (kDebugMode) {
        try {
          db.insertServerResponse(
            url: dotenv.env['API_BASE_URL']! + dotenv.env['VILLAGE']!,
            envelope: '',
            id: '',
            pwd: '',
            requestData: jsonEncode(requestPojo),
            responseData1: error,
          );
        } catch (e, stack) {
          if (kDebugMode) {
            print('Error parsing Village: $e');
            print(stack);
          }
        }
      }



      if (_isSslError(error)) {
        syncHandlerInterface.onRequestFailed(endPoint, "Connection issue.");
      } else {
        syncHandlerInterface.onRequestFailed(endPoint, error);
      }
    }
  }

  bool _isSslError(String msg) {
    return msg.contains("SSL") ||
        msg.contains("ssl") ||
        msg.contains("Handshake") ||
        msg.contains("pinning") ||
        msg.contains("failed to connect");
  }

  void _showLoading() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        dialogContext = ctx;
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  void _dismissLoading() {
    if (Navigator.canPop(dialogContext)) {
      Navigator.pop(dialogContext);
    }
  }
}
