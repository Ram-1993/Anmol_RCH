import 'package:anmol/sync/sync_coordinator.dart';
import 'package:anmol/sync/sync_progress_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SyncNotifier extends StateNotifier<SyncProgressState> {
  final SyncCoordinator coordinator;

  SyncNotifier(this.coordinator)
      : super(SyncProgressState(
          currentStep: 0,
          totalSteps: coordinator.services.length,
          innerIndex: 0,
          innerTotal: 0,
          currentApiName: coordinator.services.isNotEmpty ? coordinator.services[0].name : '',
        ));

  Future<void> startSync() async {
    coordinator.onProgress = (step, totalSteps, innerIndex, innerTotal, apiName) {
      state = state.copyWith(
        currentStep: step,
        totalSteps: totalSteps,
        innerIndex: innerIndex,
        innerTotal: innerTotal,
        currentApiName: apiName,
      );
    };

    try {
      await coordinator.startSync();
      state = state.copyWith(isCompleted: true);
    } catch (_) {}
  }

  void cancelSync() => coordinator.cancel();
}
