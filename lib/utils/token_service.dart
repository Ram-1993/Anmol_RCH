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
        await MySecurePreferences.writeString(_expKey, expiryTime.millisecondsSinceEpoch.toString());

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


