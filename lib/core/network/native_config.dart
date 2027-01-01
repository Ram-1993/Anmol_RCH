import 'package:flutter/services.dart';

class NativeConfig {
  NativeConfig._();

  static const MethodChannel _channel =
  MethodChannel('org.unicef.eanmap/native_config');

  static Future<String?> getX() async {
    return _channel.invokeMethod<String>('getX');
  }

  static Future<String?> getY() async {
    return _channel.invokeMethod<String>('getY');
  }

  static Future<String?> getAuthUrl() async {
    return _channel.invokeMethod<String>('getAuthUrl');
  }

  static Future<String?> getBaseRchUrl() async {
    return _channel.invokeMethod<String>('getBaseRchUrl');
  }

  static Future<String?> getSha256Pin() async {
    return _channel.invokeMethod<String>('getSha256Pin');
  }

  static Future<String?> getShaPin() async {
    return _channel.invokeMethod<String>('getShaPin');
  }
}