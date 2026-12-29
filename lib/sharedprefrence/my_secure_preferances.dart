
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class MySecurePreferences {
  static const _storage = FlutterSecureStorage();



  // Write String
  static Future<void> writeString(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  // Read String
  static Future<String> readString(String key, {String defaultValue = ''}) async {
    return await _storage.read(key: key) ?? defaultValue;
  }

  // Write Boolean
  static Future<void> writeBoolean(String key, bool value) async {
    await _storage.write(key: key, value: value.toString());
  }

  // Read Boolean
  static Future<bool> readBoolean(String key) async {
    String? value = await _storage.read(key: key);
    return value?.toLowerCase() == 'true';
  }

  // Write Int
  static Future<void> writeInt(String key, int value) async {
    await _storage.write(key: key, value: value.toString());
  }

  // Read Int
  static Future<int> readInt(String key) async {
    String? value = await _storage.read(key: key);
    return int.tryParse(value ?? '') ?? 0;
  }

  // Contains Key
  static Future<bool> contains(String key) async {
    final all = await _storage.readAll();
    return all.containsKey(key);
  }

  // Clear All
  static Future<void> clear() async {
    await _storage.deleteAll();
  }

  // Delete Specific Key
  static Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }
}
