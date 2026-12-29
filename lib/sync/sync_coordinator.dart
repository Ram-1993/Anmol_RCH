import 'package:drift/drift.dart';

import '../db_helper/app_database.dart';
import 'base_service.dart';

class SyncCoordinator {
  final List<BaseService> services;
  final AppDatabase db;
  bool _cancelled = false;

  void Function(
    int stepIndex,
    int totalSteps,
    int innerIndex,
    int innerTotal,
    String apiName,
  )?
  onProgress;

  void Function(String apiName)? onServiceComplete; // ✅ callback

  SyncCoordinator({required this.services, required this.db});

  void cancel() => _cancelled = true;

  Future<void> startSync() async {
    final lastProgress = await _getLastProgress();

    for (int step = lastProgress.stepIndex; step < services.length; step++) {
      _throwIfCancelled();
      final service = services[step];
      int innerStart =
      (step == lastProgress.stepIndex) ? lastProgress.innerIndex : 0;

      await _retry(() async {
        await service.execute(innerStart, (innerIndex) async {
          onProgress?.call(step, services.length, innerIndex,
              service.innerCount, service.name);
          await _markProgress(step, innerIndex, service.name,
              completed: innerIndex == service.innerCount);
        });
      });

      await _markProgress(step, service.innerCount, service.name,
          completed: true);

      // ✅ Notify UI when service is done
      onServiceComplete?.call(service.name);
    }
  }



  Future<void> _resetProgress() async {
    await db.delete(db.syncProgressTable).go();
  }

  Future<SyncProgress> _getLastProgress() async {
    final row = await (db.select(db.syncProgressTable)
      ..orderBy([(t) => OrderingTerm.desc(t.stepIndex)])
      ..limit(1))
        .getSingleOrNull();

    if (row == null) {
      return SyncProgress(
        stepIndex: 0,
        innerIndex: 0,
        isCompleted: false,
        apiName: '',
        id: 0,
        updatedAt: DateTime.now(),
      );
    }

    // 🛠 If last step is the final service and marked completed,
    // then start from the beginning (step 0) next time
    if (row.isCompleted && row.stepIndex >= services.length - 1) {
      return SyncProgress(
        stepIndex: 0,
        innerIndex: 0,
        isCompleted: false,
        apiName: '',
        id: 0,
        updatedAt: DateTime.now(),
      );
    }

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

    // 🏁 If last service is fully completed, mark sync as globally done
    if (stepIndex == services.length - 1 && completed) {
      await db
          .into(db.syncProgressTable)
          .insertOnConflictUpdate(
            progress.copyWith(isCompleted: true, updatedAt: DateTime.now()),
          );
    }
  }



  Future<void> _retry(
    Future<void> Function() func, {
    int maxAttempts = 3,
  }) async {
    int attempt = 0;
    while (true) {
      try {
        await func();
        return;
      } catch (_) {
        attempt++;
        if (attempt >= maxAttempts) rethrow;
        await Future.delayed(Duration(milliseconds: 500 * attempt));
      }
    }
  }

  void _throwIfCancelled() {
    if (_cancelled) throw Exception("Sync Cancelled");
  }
}


