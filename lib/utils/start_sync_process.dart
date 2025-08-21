/*
import 'package:anmol/utils/app_logger.dart';
import 'package:anmol/utils/sync_state.dart';

Future<void> startSyncProcess({required int startFromStep}) async {
  final totalSteps = 3; // Example: 3 APIs in sequence

  for (int step = startFromStep; step < totalSteps; step++) {
    try {
      if (step == 0) {
        await apiStep1();
      } else if (step == 1) {
        await apiStep2();
      } else if (step == 2) {
        await apiStep3();
      }

      // Save progress after each API call
      await SyncState.saveProgress(step: step + 1, totalSteps: totalSteps);
    } catch (e) {
      AppLogger.d("Error at step $step: $e");
      // stop process, will resume later
      break;
    }
  }
}

Future<void> apiStep1() async {
  AppLogger.d("API Step 1 called");
  await Future.delayed(Duration(seconds: 2)); // Simulating API call
}

Future<void> apiStep2() async {
  AppLogger.d("API Step 2 called");
  await Future.delayed(Duration(seconds: 2));
}

Future<void> apiStep3() async {
  AppLogger.d("API Step 3 called");
  await Future.delayed(Duration(seconds: 2));
}
*/



