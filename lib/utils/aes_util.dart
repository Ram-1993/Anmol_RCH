
import 'dart:math';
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

}
