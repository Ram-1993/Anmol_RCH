import 'dart:convert';
import 'dart:math';
import 'package:anmol/sharedprefrence/my_secure_preferances.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';

class AppUtils {
  static int ecRecallStatus = 0;
  static int ectRecallStatus = 0;
  static int pwRecallStatus = 0;
  static int ancRecallStatus = 0;
  static int deliveryRecallStatus = 0;
  static int irRecallStatus = 0;
  static int pncRecallStatus = 0;
  static int crRecallStatus = 0;
  static int ctRecallStatus = 0;
  static int abhaRecallStatus = 0;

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

  static Future<String> getMacAddress() async {
    try {
      final deviceInfo = DeviceInfoPlugin();

      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        if (androidInfo.version.sdkInt > 29) {
          // Android Q and above → return random UUID
          return _generateUUID();
        } else {
          // Android < Q → MAC address access is still blocked,
          // but you can use ANDROID_ID instead as a stable ID
          return androidInfo.id ?? _generateUUID();
        }
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        // On iOS, MAC is never available, so return identifierForVendor
        return iosInfo.identifierForVendor ?? _generateUUID();
      } else {
        return _generateUUID();
      }
    } catch (e) {
      return _generateUUID();
    }
  }

  static String _generateUUID() {
    return "${DateTime.now().millisecondsSinceEpoch}-${Random().nextInt(999999)}";
  }

  static Future<String> getAppVersionForMobileId() async {
    return await _getCurrentVersionMobileId();
  }

  static Future<String> _getCurrentVersionMobileId() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String currentVersion = packageInfo.version; // e.g., "1.2.3"

      // Split version by "."
      List<String> currentVersionParts = currentVersion.split(".");

      // Handle cases where version may not have 3 parts
      while (currentVersionParts.length < 3) {
        currentVersionParts.add("0");
      }

      // Combine without dots: "1.2.3" -> "123"
      String versionForMobileId =
          "${currentVersionParts[0]}${currentVersionParts[1]}${currentVersionParts[2]}";

      return versionForMobileId;
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching version: $e");
      }
      return "000"; // default if error
    }
  }

  List<String> getFinancialYearFromCurrentYear() {
    int fEndYear;
    int fStartYear;
    DateTime now = DateTime.now();
    int year = now.year;
    int month = now.month;

    // ✅ Financial year starts in April
    if (month < 4) {
      fEndYear = year;
      fStartYear = year - 1;
    } else {
      fEndYear = year + 1;
      fStartYear = year;
    }

    List<String> myList = [];
    for (int i = 0; i < 10; i++) {
      if (i == 0) {
        myList.add("All");
      } else if (i == 1) {
        String endYear = fEndYear.toString();
        myList.add("$fStartYear-${endYear.substring(endYear.length - 2)}");
      } else {
        fStartYear = fStartYear - 1;
        fEndYear = fEndYear - 1;
        String endYear = fEndYear.toString();
        myList.add("$fStartYear-${endYear.substring(endYear.length - 2)}");
      }
    }

    return myList;
  }

  static Future<String> getVersionName() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }

}
