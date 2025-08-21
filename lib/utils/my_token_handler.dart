import 'package:flutter/material.dart';
import 'token_handler.dart';
import 'request_type.dart';

class MyTokenHandler implements TokenHandler {
  @override
  void onTokenReceived(String token, RequestType requestId) {
    debugPrint('✅ Token received: $token for request: $requestId');
    // Store token or notify listeners
  }

  @override
  void onTokenRequestFailed(String reason, RequestType requestId) {
    debugPrint('❌ Token request failed: $reason for request: $requestId');
    // Show alert or retry
  }
}
