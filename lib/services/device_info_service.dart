
import 'package:android_id/android_id.dart';

class DeviceInfoService {
  /// Returns the Android device ID.
  /// Equivalent to the Android 10+ branch of the Java method.
  static Future<String> getImeiNumberSim1() async {
    try {
      final androidId = await const AndroidId().getId();

      if (androidId != null && androidId.isNotEmpty) {
        return androidId;
      }

      throw Exception('Unable to retrieve Android ID');
    } catch (e) {
      throw Exception('Device ID error: $e');
    }
  }
}
