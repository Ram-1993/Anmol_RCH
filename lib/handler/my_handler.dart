import 'package:flutter/foundation.dart';

import '../interface/sync_handler_interface.dart';

class MyHandler implements SyncHandlerInterface {
  @override
  void onRequestFailed(String endPoint, String message) {
    if (kDebugMode) {
      print("FAILED → $endPoint → $message");
    }
  }

  @override
  void onRequestSuccess(String endPoint, String responseData) {
    if (kDebugMode) {
      print("SUCCESS → $endPoint → $responseData");
    }
  }
}
