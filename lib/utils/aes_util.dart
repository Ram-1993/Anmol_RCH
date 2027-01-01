
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'aes_crypt.dart';

class AESUtil {
  static String generateInput(String deel, String input) {
    AESCrypt? aesCrypt;
    try {
      aesCrypt = AESCrypt();
    } catch (e) {
      print('Error creating AESCrypt: $e');
      return '';
    }

    String? output;
    try {
      output = aesCrypt.encryptString(input, deel).replaceAll('\n', '');
    } catch (e) {
      print('Error encrypting: $e');
      return '';
    }

    return output;
  }

  /// Gets encrypted deel hash key
  /// Equivalent to your getDeelHashKey method
  static String getDeelHashKey(String deelData) {
    String? deel;

    AESCrypt? aesCrypt;
    try {
      aesCrypt = AESCrypt();

      // Encrypt deelData using GlobalVariable.getHashKey() as key
      deel = aesCrypt.encryptString(deelData, r'@W!$I8o8*UnWNsasysSQ#');
    } catch (e) {
      print('Error in getDeelHashKey: $e');
      return '';
    }

    return deel ?? '';
  }

  static String getDecryptString(String deelData) {
    String? deel;

    AESCrypt? aesCrypt;
    try {
      aesCrypt = AESCrypt();

      // Encrypt deelData using GlobalVariable.getHashKey() as key
      deel = aesCrypt.decryptString(deelData, r'@W!$I8o8*UnWNsasysSQ#');
    } catch (e) {
      print('Error in getDecryptString: $e');
      return '';
    }

    return deel ?? '';
  }

  /// Decrypts off the UI thread for big payloads (AES on a large page can
  /// block the UI for hundreds of ms). Small payloads run inline.
  static Future<String> decryptAsync(String deelData) {
    if (deelData.length < 20000) return Future.value(getDecryptString(deelData));
    return compute(getDecryptString, deelData);
  }

  /// jsonDecode off the UI thread for big payloads.
  static Future<dynamic> jsonDecodeAsync(String source) {
    if (source.length < 20000) return Future.value(jsonDecode(source));
    return compute(_jsonDecodeTop, source);
  }
}

dynamic _jsonDecodeTop(String s) => jsonDecode(s);
