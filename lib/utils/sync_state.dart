import '../sharedprefrence/my_secure_preferances.dart';



class SyncState {
  static const _lastStepKey = 'lastStep';
  static const _totalStepsKey = 'totalSteps';
  static const _isLoggedInKey = 'isLoggedIn';
  static const _isFtdCompletedKey = 'isFtdCompleted';
  static const _isPinSetKey = 'isPinSet';

  // Save sync progress
  static Future<void> saveProgress({
    required int step,
    required int totalSteps,
  }) async {
    await MySecurePreferences.writeInt(_lastStepKey, step);
    await MySecurePreferences.writeInt(_totalStepsKey, totalSteps);
  }

  static Future<int> getLastStep() async {
    return await MySecurePreferences.readInt(_lastStepKey) ?? 0;
  }

  static Future<int> getTotalSteps() async {
    return await MySecurePreferences.readInt(_totalStepsKey) ?? 0;
  }

  // Login status
  static Future<void> setLoggedIn(bool value) async {
    await MySecurePreferences.writeBoolean(_isLoggedInKey, value);
  }

  static Future<bool> isLoggedIn() async {
    return await MySecurePreferences.readBoolean(_isLoggedInKey) ?? false;
  }

  // FTD completion status
  static Future<void> setFtdCompleted(bool value) async {
    await MySecurePreferences.writeBoolean(_isFtdCompletedKey, value);
  }

  static Future<bool> isFtdCompleted() async {
    return await MySecurePreferences.readBoolean(_isFtdCompletedKey) ?? false;
  }

  // PIN status
  static Future<void> setPinSet(bool value) async {
    await MySecurePreferences.writeBoolean(_isPinSetKey, value);
  }

  static Future<bool> isPinSet() async {
    return await MySecurePreferences.readBoolean(_isPinSetKey) ?? false;
  }
}
