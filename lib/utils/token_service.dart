import 'dart:async';
import 'dart:convert';

import 'package:anmol/sharedprefrence/my_secure_preferances.dart';

import 'package:anmol/utils/request_type.dart';
import 'package:anmol/utils/token_handler.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tokenManagerProvider = Provider<ApiTokenManager>((ref) {
  return ApiTokenManager(ref);
});

class ApiTokenManager {
  final Ref ref;
  static const _tokenKey = "access_token";
  static const _expKey = "token_expiry";

  Completer<String?>? _refreshCompleter;

  ApiTokenManager(this.ref);

  /// Get valid token (auto refresh if expired or null)
  Future<String?> getValidToken(RequestType type, {TokenHandler? handler}) async {
    try {
      final token = await MySecurePreferences.readString(_tokenKey);
      final expiryStr = await MySecurePreferences.readString(_expKey);

      final expiryTime = expiryStr != null && int.tryParse(expiryStr) != null
          ? DateTime.fromMillisecondsSinceEpoch(int.parse(expiryStr))
          : null;

      // If token is valid, return immediately
      if (token != null && expiryTime != null && DateTime.now().isBefore(expiryTime)) {
        handler?.onTokenReceived(token, type);
        return token;
      }

      // If a refresh is already in progress, wait for it
      if (_refreshCompleter != null) {
        return _refreshCompleter!.future;
      }

      // Otherwise, start a new refresh
      _refreshCompleter = Completer<String?>();
      final newToken = await _refreshToken(handler, type);
      _refreshCompleter!.complete(newToken);
      _refreshCompleter = null;
      return newToken;
    } catch (e) {
      // On any error, try refreshing token
      return await _refreshToken(handler, type);
    }
  }

  /// Refresh token from API
  Future<String?> _refreshToken(TokenHandler? handler, RequestType type) async {
    try {
      final dio = Dio();
      dio.options.headers = {
        'Authorization': _getBasicAuthHeader(),
        'Content-Type': 'application/x-www-form-urlencoded',
      };

      dio.interceptors.clear(); // prevent multiple interceptors
      final response = await dio.post(
        '${dotenv.env['API_BASE_URL']}${dotenv.env['AUTH_TOKEN']}',
        data: {"grant_type": "client_credentials", "scope": "napix"},
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );

      if (response.statusCode == 200 && response.data != null) {
        final token = response.data['access_token'];
        final expiresIn = response.data['expires_in'];
        final expiryTime = DateTime.now().add(Duration(seconds: expiresIn));

        await MySecurePreferences.writeString(_tokenKey, token);
        await MySecurePreferences.writeString(
          _expKey,
          expiryTime.millisecondsSinceEpoch.toString(),
        );

        handler?.onTokenReceived(token, type);
        return token;
      } else {
        handler?.onTokenRequestFailed("Failed to fetch token", type);
      }
    } catch (e) {
      handler?.onTokenRequestFailed(e.toString(), type);
    }
    return null;
  }

  String _getBasicAuthHeader() {
    final clientId = dotenv.env['CLIENT_ID']!;
    final clientSecret = dotenv.env['CLIENT_SECRET']!;
    return "Basic ${base64Encode(utf8.encode('$clientId:$clientSecret'))}";
  }
}


// final tokenManagerProvider = Provider<ApiTokenManager>((ref) {
//   return ApiTokenManager(ref);
// });
//
// class ApiTokenManager {
//   final Ref ref;
//   static const _tokenKey = "access_token";
//   static const _expKey = "token_expiry";
//
//   ApiTokenManager(this.ref);
//
//
//   Future<String?> getValidToken(TokenHandler? handler, RequestType type) async {
//     final token = await MySecurePreferences.readString(_tokenKey);
//     final expiry = await MySecurePreferences.readString(_expKey);
//
//     // 🟡 First-time case: no token or no expiry stored
//     if (token == null || expiry == null || expiry.isEmpty ||
//         int.tryParse(expiry) == null) {
//       // Call refreshToken to fetch a new one
//       return _refreshToken(handler, type);
//     }
//
//     // 🔵 If expiry exists but token expired
//     final expiryTime = DateTime.fromMillisecondsSinceEpoch(int.parse(expiry));
//     if (DateTime.now().isAfter(expiryTime)) {
//       return _refreshToken(handler, type);
//     }
//
//     // ✅ Token is valid
//     handler?.onTokenReceived(token, type);
//     return token;
//   }
//
//
//   //   Future<String?> getValidToken(TokenHandler? handler, RequestType type) async {
//   //   final token = await MySecurePreferences.readString(_tokenKey);
//   //   final expiry = await MySecurePreferences.readString(_expKey);
//   //
//   //   if (token == null || expiry == null) {
//   //     return _refreshToken(handler, type);
//   //   }
//   //   if (expiry.isEmpty || int.tryParse(expiry) == null) {
//   //     throw FormatException('Invalid expiry value: $expiry');
//   //   }
//   //
//   //   final expiryTime = DateTime.fromMillisecondsSinceEpoch(int.parse(expiry));
//   //   if (DateTime.now().isAfter(expiryTime)) {
//   //     return _refreshToken(handler, type);
//   //   }
//   //
//   //   handler?.onTokenReceived(token, type);
//   //   return token;
//   // }
//
//   Future<String?> _refreshToken(TokenHandler? handler, RequestType type) async {
//     try {
//       final dio = Dio();
//       dio.options.headers = {
//         'Authorization': _getBasicAuthHeader(),
//         'Content-Type': 'application/x-www-form-urlencoded',
//       };
//
//       final response = await dio.post(
//         '${dotenv.env['API_BASE_URL']}${dotenv.env['AUTH_TOKEN']}',
//         data: {"grant_type": "client_credentials", "scope": "napix"},
//         options: Options(contentType: Headers.formUrlEncodedContentType),
//       );
//
//       if (response.statusCode == 200 && response.data != null) {
//         final token = response.data['access_token'];
//         final expiresIn = response.data['expires_in'];
//         final expiryTime = DateTime.now().add(Duration(seconds: expiresIn));
//
//         await MySecurePreferences.writeString(_tokenKey, token);
//         await MySecurePreferences.writeString(
//           _expKey,
//           expiryTime.millisecondsSinceEpoch.toString(),
//         );
//
//         handler?.onTokenReceived(token, type);
//         return token;
//       } else {
//         handler?.onTokenRequestFailed("Failed to fetch token", type);
//       }
//     } catch (e) {
//       handler?.onTokenRequestFailed(e.toString(), type);
//     }
//
//     return null;
//   }
//
//   String _getBasicAuthHeader() {
//     final clientId = dotenv.env['CLIENT_ID']!;
//     final clientSecret = dotenv.env['CLIENT_SECRET']!;
//     final authString = "$clientId:$clientSecret";
//     return "Basic ${base64Encode(utf8.encode(authString))}";
//   }
// }

// class ApiTokenManager {
//   static int sslHandshakeAttempt = 0;
//
//   final Dio _dio = Dio();
//   final TokenHandler mTokenHandler;
//   final RequestType requestId;
//
//   ApiTokenManager({required this.mTokenHandler, required this.requestId});
//
//   Future<void> requestToken() async {
//     try {
//        _dio.options.headers = {
//         'Authorization': AppUtils.getBasicAuthHeader(),
//         'Content-Type': 'application/x-www-form-urlencoded',
//       };
//
//       final response = await _dio.post(
//         '${dotenv.env['API_BASE_URL']}/oauth2/token',
//         data: {"grant_type": "client_credentials", "scope": "napix"},
//         options: Options(contentType: Headers.formUrlEncodedContentType),
//       );
//       // AppLogger.d('Response:oauth0 $response');
//
//       if (response.statusCode == 200 && response.data != null) {
//         final message = response.statusMessage?.toLowerCase() ?? '';
//         if (message.contains("ssl handshake")) {
//           _handleSSLHandshake();
//         } else {
//           final token = response.data['access_token'];
//           final expiresIn = response.data['expires_in']; // in seconds
//
//           await MySecurePreferences.writeString("token", token);
//
//           final expiryTime = DateTime.now().add(Duration(seconds: expiresIn));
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
//         mTokenHandler.onTokenRequestFailed(
//           "Facing connection issue",
//           requestId,
//         );
//       } else {
//         final message = response.statusMessage?.toLowerCase() ?? '';
//         if (message.contains("ssl handshake")) {
//           _handleSSLHandshake();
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
//         _handleSSLHandshake();
//       } else {
//         mTokenHandler.onTokenRequestFailed(errorMsg, requestId);
//       }
//     } catch (e) {
//       final errorMessage = e.toString().toLowerCase();
//       if (errorMessage.contains("ssl handshake")) {
//         _handleSSLHandshake();
//       } else {
//         mTokenHandler.onTokenRequestFailed(
//           "Token request failed: ${e.toString()}",
//           requestId,
//         );
//       }
//     }
//   }
//
//   void _handleSSLHandshake() {
//     if (sslHandshakeAttempt == 0) {
//       sslHandshakeAttempt = 1;
//       requestToken(); // retry
//     } else {
//       sslHandshakeAttempt = 0;
//       mTokenHandler.onTokenRequestFailed("Facing connection issue", requestId);
//     }
//   }
//
//
//
// }
