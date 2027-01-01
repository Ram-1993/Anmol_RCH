import 'package:drift/drift.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import 'base_service.dart';

class SyncCancelledException implements Exception {
  @override
  String toString() => 'Sync cancelled';
}

class SyncCoordinator {
  final List<BaseService> services;
  final AppDatabase db;

  bool _cancelled = false;
  bool _running = false;

  void Function(
    int stepIndex,
    int totalSteps,
    int innerIndex,
    int innerTotal,
    String apiName,
  )?
  onProgress;

  void Function(String apiName)? onServiceComplete;

  /// Called when a service ends, on success AND on failure/cancel, with the
  /// time that service actually ran in this attempt.
  void Function(String apiName, Duration elapsed, bool success)?
  onServiceDuration;

  SyncCoordinator({required this.services, required this.db});

  bool get isRunning => _running;

  void cancel() {
    _cancelled = true;
    DioClient.cancelAll(); // ADD
  }

  Future<void> startSync() async {
    if (_running) return; // ignore double taps / retry while running
    _running = true;
    _cancelled = false;

    try {
      final lastProgress = await _getLastProgress();

      for (int step = lastProgress.stepIndex; step < services.length; step++) {
        _throwIfCancelled();

        final service = services[step];
        int innerStart = (step == lastProgress.stepIndex)
            ? lastProgress.innerIndex
            : 0;

        onProgress?.call(
          step,
          services.length,
          innerStart,
          service.innerCount,
          service.name,
        );

        final watch = Stopwatch()..start();
        try {
          await _retry(() async {
            await service.execute(innerStart, (innerIndex) async {
              _throwIfCancelled(); // stops inside the inner loop
              innerStart = innerIndex; // a retry resumes from this item
              onProgress?.call(
                step,
                services.length,
                innerIndex,
                service.innerCount,
                service.name,
              );
              await _markProgress(step, innerIndex, service.name);
            });
          });
        } catch (_) {
          watch.stop();
          onServiceDuration?.call(service.name, watch.elapsed, false);
          // Keep failed/cancelled service as the resume point
          try {
            await _markProgress(step, innerStart, service.name);
          } catch (_) {}
          rethrow; // stops the whole sync, next service never starts
        }

        // Reached only when execute() finished without error
        watch.stop();
        await _markProgress(
          step,
          service.innerCount,
          service.name,
          completed: true,
        );
        onServiceDuration?.call(service.name, watch.elapsed, true);
        onServiceComplete?.call(service.name);
      }
    } finally {
      _running = false;
    }
  }

  /// Read-only: names of services already finished by an earlier (failed or
  /// cancelled) run, so the UI can show them after an app restart.
  /// Returns [] when the last sync finished completely (next sync is fresh).
  Future<List<String>> previouslyCompleted() async {
    final rows = await (db.select(
      db.syncProgressTable,
    )..orderBy([(t) => OrderingTerm.asc(t.stepIndex)])).get();
    if (rows.isEmpty) return [];
    final last = rows.last;
    if (last.isCompleted && last.stepIndex + 1 >= services.length) return [];
    return [
      for (final r in rows)
        if (r.isCompleted && r.stepIndex >= 0 && r.stepIndex < services.length)
          services[r.stepIndex].name,
    ];
  }

  Future<void> _resetProgress() async {
    await db.delete(db.syncProgressTable).go();
  }

  SyncProgress _at(int step, int inner) => SyncProgress(
    stepIndex: step,
    innerIndex: inner,
    isCompleted: false,
    apiName: '',
    id: 0,
    updatedAt: DateTime.now(),
  );

  Future<SyncProgress> _getLastProgress() async {
    final row =
        await (db.select(db.syncProgressTable)
              ..orderBy([(t) => OrderingTerm.desc(t.stepIndex)])
              ..limit(1))
            .getSingleOrNull();

    if (row == null) return _at(0, 0);

    if (row.isCompleted) {
      final next = row.stepIndex + 1;

      // Whole sync finished earlier: clear old rows and start fresh
      if (next >= services.length) {
        await _resetProgress();
        return _at(0, 0);
      }

      // Completed service must not run again
      return _at(next, 0);
    }

    // Failed / cancelled service: resume at same step and inner index
    return row;
  }

  Future<void> _markProgress(
    int stepIndex,
    int innerIndex,
    String apiName, {
    bool completed = false,
  }) async {
    final progress = SyncProgress(
      id: stepIndex + 1,
      apiName: apiName,
      stepIndex: stepIndex,
      innerIndex: innerIndex,
      isCompleted: completed,
      updatedAt: DateTime.now(),
    );
    await db.into(db.syncProgressTable).insertOnConflictUpdate(progress);
  }

  Future<void> _retry(
    Future<void> Function() func, {
    int maxAttempts = 1, // CHANGED: Dio already retries network errors
  }) async {
    int attempt = 0;
    while (true) {
      try {
        await func();
        return;
      } on SyncCancelledException {
        rethrow;
      } catch (_) {
        if (_cancelled) {
          throw SyncCancelledException(); // ADD: Dio cancel -> clean cancel
        }
        attempt++;
        if (attempt >= maxAttempts) rethrow;
        await Future.delayed(Duration(milliseconds: 500 * attempt));
      }
    }
  }

  void _throwIfCancelled() {
    if (_cancelled) throw SyncCancelledException();
  }
}
