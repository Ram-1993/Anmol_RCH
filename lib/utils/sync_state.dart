import '../sharedprefrence/my_secure_preferances.dart';

class SyncState {
  static const _lastStepKey = 'lastStep';
  static const _totalStepsKey = 'totalSteps';
  static const _isLoggedInKey = 'isLoggedIn';

  static Future<void> saveProgress({required int step, required int totalSteps}) async {
    await MySecurePreferences.writeInt(_lastStepKey, step);
    await MySecurePreferences.writeInt(_totalStepsKey, totalSteps);
  }

  static Future<int> getLastStep() async {
    return await MySecurePreferences.readInt(_lastStepKey) ?? 0;
  }

  static Future<int> getTotalSteps() async {
    return await MySecurePreferences.readInt(_totalStepsKey) ?? 0;
  }

  static Future<void> setLoggedIn(bool value) async {
    await MySecurePreferences.writeBoolean(_isLoggedInKey, value);
  }

  static Future<bool> isLoggedIn() async {
    return await MySecurePreferences.readBoolean(_isLoggedInKey) ?? false;
  }
}
