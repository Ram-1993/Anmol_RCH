import 'dart:convert';
import 'package:anmol/sharedprefrence/my_secure_preferances.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:io';

class AppUtils {
  static Future<bool> isFetchToken() async {
    final token = await getBearerToken();
    final expired = await isTokenExpired();

    if (kDebugMode) {
      print('Token: $token');
      print('Token expired: $expired');
    }

    if (token.isEmpty || expired) {
      return false;
    }
    return true;
  }

  static Future<String> getBearerToken() async {
    return await MySecurePreferences.readString("token");
  }

  static Future<void> setBearerToken(String token) async {
    await MySecurePreferences.writeString("token", token);
  }

  static Future<bool> isTokenExpired() async {
    final expTimeStr = await MySecurePreferences.readString('expTime');
    if (expTimeStr.isEmpty) return true;

    final expTimeMillis = int.tryParse(expTimeStr);
    if (expTimeMillis == null) return true;

    final now = DateTime.now().millisecondsSinceEpoch;
    return now > expTimeMillis;
  }

  static Future<void> setTokenExpiry(int expiryMillisSinceEpoch) async {
    await MySecurePreferences.writeString(
      'expTime',
      expiryMillisSinceEpoch.toString(),
    );
  }

  static String getBasicAuthHeader() {
    final clientId = dotenv.env['CLIENT_ID'] ?? '';
    final clientSecret = dotenv.env['CLIENT_SECRET'] ?? '';
    final basicAuth =
        'Basic ${base64Encode(utf8.encode('$clientId:$clientSecret'))}';
    return basicAuth;
  }

  static Future<String> getIPAddress({bool useIPv4 = true}) async {
    try {
      for (var interface in await NetworkInterface.list()) {
        for (var addr in interface.addresses) {
          if (!addr.isLoopback) {
            if (useIPv4 && addr.type == InternetAddressType.IPv4) {
              return addr.address;
            } else if (!useIPv4 && addr.type == InternetAddressType.IPv6) {
              return addr.address.toUpperCase().split('%').first;
            }
          }
        }
      }
    } catch (e) {
      // Handle or log exception if needed
    }
    return '';
  }
}
