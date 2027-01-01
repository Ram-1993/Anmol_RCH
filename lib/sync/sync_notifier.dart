import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/sync_state.dart';
import 'sync_coordinator.dart';
import 'sync_progress_state.dart';

class SyncNotifier extends StateNotifier<SyncProgressState> {
  final SyncCoordinator coordinator;

  // Time of earlier attempts in this session (so a Retry keeps counting).
  Duration _accumulated = Duration.zero;
  final Stopwatch _runWatch = Stopwatch();
  final Stopwatch _apiWatch = Stopwatch();
  Timer? _ticker;

  SyncNotifier(this.coordinator)
    : super(
        SyncProgressState(
          currentStep: 0,
          totalSteps: coordinator.services.length,
          innerIndex: 0,
          innerTotal: 0,
          totalElapsed: Duration.zero,
          currentApiName: coordinator.services.isNotEmpty
              ? coordinator.services[0].name
              : '',
          errorMessage: '',
          isCompleted: false,
          completedApis: [],
        ),
      );

  static String formatShort(Duration d) {
    if (d.inMinutes >= 1) {
      return '${d.inMinutes}m ${d.inSeconds % 60}s';
    }
    return '${(d.inMilliseconds / 1000).toStringAsFixed(1)}s';
  }

  void _startTicker() {
    _runWatch
      ..reset()
      ..start();
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (!mounted) return;
      state = state.copyWith(
        totalElapsed: _accumulated + _runWatch.elapsed,
        currentApiElapsed: _apiWatch.elapsed,
      );
    });
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
    _runWatch.stop();
    _apiWatch.stop();
    _accumulated += _runWatch.elapsed;
    if (mounted) {
      state = state.copyWith(
        totalElapsed: _accumulated,
        currentApiElapsed: _apiWatch.elapsed,
      );
    }
  }

  Future<void> startSync() async {
    if (coordinator.isRunning) return;

    // Prevent completed FTD from starting again.
    final ftdCompleted = await SyncState.isFtdCompleted();

    if (ftdCompleted) {
      if (mounted) {
        state = state.copyWith(isCompleted: true);
      }
      return;
    }
    // if (state.isCompleted) {
    //   // Previous sync fully finished: start a fresh checklist and clock.
    //   _accumulated = Duration.zero;
    //   state = state.copyWith(
    //     completedApis: [],
    //     currentStep: 0,
    //     innerIndex: 0,
    //     totalElapsed: Duration.zero,
    //   );
    // }
    else if (state.completedApis.isEmpty) {
      // App was restarted after a failure: show what is already done in DB.
      try {
        final done = await coordinator.previouslyCompleted();
        if (mounted && done.isNotEmpty) {
          state = state.copyWith(completedApis: [for (final n in done) '✅ $n']);
        }
      } catch (_) {}
    }
    state = state.copyWith(errorMessage: '', isCompleted: false);

    coordinator.onProgress =
        (step, totalSteps, innerIndex, innerTotal, apiName) {
          if (!mounted) return;
          // A new service started -> restart the per-API clock.
          if (apiName != state.currentApiName) {
            _apiWatch
              ..reset()
              ..start();
          }
          state = state.copyWith(
            currentStep: step,
            totalSteps: totalSteps,
            innerIndex: innerIndex,
            innerTotal: innerTotal,
            currentApiName: apiName,
          );
        };

    coordinator.onServiceDuration = (apiName, elapsed, success) {
      if (!mounted) return;
      if (success) {
        final updated = List<String>.from(state.completedApis)
          ..add('✅ $apiName (${formatShort(elapsed)})');
        state = state.copyWith(completedApis: updated);
      }
    };

    _apiWatch
      ..reset()
      ..start();
    _startTicker();

    try {
      await coordinator.startSync();

      // All FTD APIs completed successfully.
      await SyncState.setFtdCompleted(true);

      _stopTicker();

      if (mounted) {
        state = state.copyWith(isCompleted: true, errorMessage: '');
      }
    } on SyncCancelledException {
      _stopTicker(); // position is saved, no error screen
    } catch (e) {
      _stopTicker();
      // currentStep / currentApiName / innerIndex still point at the failed service
      if (mounted) {
        state = state.copyWith(errorMessage: e.toString(), isCompleted: false);
      }
    }
  }

  void cancelSync() => coordinator.cancel();

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
