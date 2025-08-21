import 'dart:convert';
import 'dart:typed_data';
import 'package:encrypt/encrypt.dart';

class AESCrypt {
  static const String characterEncoding = 'utf-8';
  static const String aesEncryptionAlgorithm = 'AES';

  // You'll need to define this based on your GlobalVariable.getCipherTransformation()
  // Common values: 'AES/CBC/PKCS5Padding' or 'AES/CBC/PKCS7Padding'
  static const String cipherTransformation = 'AES/CBC/PKCS7';

  /// Decrypts cipher text using AES with given key and IV
  static Uint8List decrypt(
    Uint8List cipherText,
    Uint8List key,
    Uint8List initialVector,
  ) {
    final encrypter = Encrypter(
      AES(Key(key), mode: AESMode.cbc, padding: 'PKCS7'),
    );
    final iv = IV(initialVector);
    final encrypted = Encrypted(cipherText);
    final decrypted = encrypter.decryptBytes(encrypted, iv: iv);
    return Uint8List.fromList(decrypted);
  }

  /// Encrypts plain text using AES with given key and IV
  Uint8List encrypt(
    Uint8List plainText,
    Uint8List key,
    Uint8List initialVector,
  ) {
    final encrypter = Encrypter(
      AES(Key(key), mode: AESMode.cbc, padding: 'PKCS7'),
    );
    final iv = IV(initialVector);
    final encrypted = encrypter.encryptBytes(plainText, iv: iv);
    return encrypted.bytes;
  }

  /// Converts string key to 16-byte key (AES-128)
  Uint8List _getKeyBytes(String key) {
    final keyBytes = Uint8List(16); // 16 bytes for AES-128
    final parameterKeyBytes = utf8.encode(key);
    final length = parameterKeyBytes.length < keyBytes.length
        ? parameterKeyBytes.length
        : keyBytes.length;

    for (int i = 0; i < length; i++) {
      keyBytes[i] = parameterKeyBytes[i];
    }

    return keyBytes;
  }

  /// Encrypts plaintext using AES 128bit key and returns a base64 encoded string
  /// Uses the key as both encryption key and IV (same as Java version)
  String encryptString(String plainText, String key) {
    final plainTextBytes = utf8.encode(plainText);
    final keyBytes = _getKeyBytes(key);
    final encryptedBytes = encrypt(
      Uint8List.fromList(plainTextBytes),
      keyBytes,
      keyBytes,
    );
    return base64.encode(encryptedBytes);
  }

  /// Decrypts a base64 encoded string using the given key
  /// Uses the key as both decryption key and IV (same as Java version)
  String decryptString(String encryptedText, String key) {
    final cipheredBytes = base64.decode(encryptedText);
    final keyBytes = _getKeyBytes(key);
    final decryptedBytes = decrypt(
      Uint8List.fromList(cipheredBytes),
      keyBytes,
      keyBytes,
    );
    return utf8.decode(decryptedBytes);
  }
}
