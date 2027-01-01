import 'dart:convert';
import 'dart:math';

import 'package:anmol/sharedprefrence/my_secure_preferances.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';



class AppUtils {
  static final List<String> months = ["JAN", "FEB", "MAR", "APR", "MAY", "JUN", "JUL", "AUG", "SEP", "OCT", "NOV", "DEC"];

  static final List<String> restrictedWords = ["HIV", "AIDS", "H.I.V", "A.I.D.S", "H_I_V", "A_I_D_S", "ELISA", "E.L.I.S.A", "E_L_I_S_A", "ELIZA",
    "E.L.I.Z.A", "E_L_I_Z_A", "SERO", "S.E.R.O", "S_E_R_O", "H I V", "A I D S", "E L I S A", "S E R O"];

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
      debugPrint('Token: $token');
      debugPrint('Token expired: $expired');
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

  ///It converts date from 2025-01-01 format to 01-Jan-2025 format.
  static String strToDate(String? dstr) {
    String dateStr = "-";
    if (dstr != null) {
      List<String> dtStr = dstr.split("-");
      if (dtStr.length > 2) {
        int monthIndex = int.parse(dtStr[1]) - 1;
        dateStr = "${dtStr[2]}-${months[monthIndex]}-${dtStr[0]}";
      }
      else {
        dateStr = dstr;
      }
    }
    // debugPrint("dstr: $dstr");
    // debugPrint("dateStr: $dateStr");

    return dateStr;
  }

  static Future<void> dialNumber(BuildContext context, String mobile) async {
    final phone = Uri(scheme: 'tel', path: mobile.trim());

    try {
      if(await canLaunchUrl(phone)) {
        await launchUrl(phone);
      }
      else {
        showAlertDialog(context, 'Error', 'no_sim_found'.tr);
      }
    }
    catch(e) {
      showAlertDialog(context, 'Error', 'no_sim_found'.tr);
    }
  }

  static void showAlertDialog(BuildContext context, String title, String message) {
    // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK')
          )
        ],
      ),
    );
  }

  static Future<void> shareDetails(BuildContext context, String shareBody, String subject) async {
    // For positioning the share sheet (especially useful on iPad / web)
    final box = context.findRenderObject() as RenderBox?;

    final result = await SharePlus.instance.share(
      ShareParams(
        text: shareBody,
        subject: subject,
        // Optional: provide where share sheet should originate (for iPad etc)
        sharePositionOrigin: box != null
            ? box.localToGlobal(Offset.zero) & box.size
            : null,
      )
    );

    // You can optionally check the result
    if(result.status == ShareResultStatus.success) {
      debugPrint('Shared successfully!');
    }
    else if (result.status == ShareResultStatus.dismissed) {
      debugPrint('Share cancelled.');
    }
    else {
      debugPrint('Share failed: ${result.status}');
    }
  }

  static bool filterForRestrictedWordsInGivenString(String givenText) {

    // 1. Remove special symbols
    String cleanedInput = givenText.replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), "");

    // 2. Remove extra spaces
    cleanedInput = cleanedInput.replaceAll(RegExp(r'\s+'), "");

    // 3. Convert to lowercase
    String normalizedInput = cleanedInput.toLowerCase();

    // Debug print (equivalent of PrintLogClass.printLogI)
    debugPrint("normalizedInput: $normalizedInput");

    // 4. Check for restricted words
    for (String restrictedWord in restrictedWords) {
      String normalizedForbiddenWord =
      restrictedWord.replaceAll(RegExp(r'[^a-zA-Z0-9]'), "").toLowerCase();

      if (normalizedInput.contains(normalizedForbiddenWord)) {
        return true; // restricted word found
      }
    }

    return false; // safe text
  }



  static Future<bool> isNetworkAvailable() async {
    final connectivityResult =
    await Connectivity().checkConnectivity();

    return connectivityResult.any(
          (result) =>
      result == ConnectivityResult.mobile ||
          result == ConnectivityResult.wifi ||
          result == ConnectivityResult.ethernet,
    );
  }



  static const MethodChannel _deviceChannel =
  MethodChannel('anmol/device_info');

  static Future<String> getImeiNumberSim1() async {
    try {
      final String? androidId =
      await _deviceChannel.invokeMethod<String>('getAndroidId');

      if (androidId == null || androidId.isEmpty) {
        throw Exception('Android ID is empty or unavailable');
      }

      debugPrint('Android ID: $androidId');

      return androidId;
    } catch (e, stackTrace) {
      debugPrint('Android ID error: $e');
      debugPrintStack(stackTrace: stackTrace);
      rethrow;
    }
  }

}
