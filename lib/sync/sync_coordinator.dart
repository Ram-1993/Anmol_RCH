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

  SyncCoordinator({required this.services, required this.db});

  void cancel() => _cancelled = true;

  Future<void> startSync() async {
    final lastProgress = await _getLastProgress();

    for (int step = lastProgress.stepIndex; step < services.length; step++) {
      _throwIfCancelled();
      final service = services[step];
      int innerStart = (step == lastProgress.stepIndex) ? lastProgress.innerIndex : 0;

      await _retry(() async {
        await service.execute(innerStart, (innerIndex) async {
          onProgress?.call(step, services.length, innerIndex, service.innerCount, service.name);
          await _markProgress(step, innerIndex, service.name, completed: innerIndex == service.innerCount);
        });
      });

      await _markProgress(step, service.innerCount, service.name, completed: true);
    }
  }
  // Future<void> startSync() async {
  //   final lastProgress = await _getLastProgress();
  //
  //   for (int step = lastProgress.stepIndex; step < services.length; step++) {
  //     _throwIfCancelled();
  //     final service = services[step];
  //     int innerStart = (step == lastProgress.stepIndex) ? lastProgress.innerIndex : 0;
  //
  //     await _retry(() async {
  //       await service.execute(innerStart, (innerIndex) async {
  //         onProgress?.call(step, services.length, innerIndex, service.innerCount, service.name);
  //         await _markProgress(step, innerIndex, service.name, completed: innerIndex == service.innerCount);
  //       });
  //     });
  //
  //     await _markProgress(step, service.innerCount, service.name, completed: true);
  //
  //     // 🔥 Handle conditional branching
  //     final next = nextServices();
  //     if (next.isNotEmpty) {
  //       services.insertAll(step + 1, next);
  //     }
  //   }
  // }

  // Future<void> startSync() async {
  //   final lastProgress = await _getLastProgress();
  //
  //   // Use a queue (mutable list) to manage services dynamically
  //   final queue = <BaseService>[];
  //   queue.addAll(services);
  //
  //   var step = lastProgress.stepIndex;
  //
  //   while (step < queue.length) {
  //     _throwIfCancelled();
  //
  //     final service = queue[step];
  //     int innerStart = (step == lastProgress.stepIndex) ? lastProgress.innerIndex : 0;
  //
  //     await _retry(() async {
  //       await service.execute(innerStart, (innerIndex) async {
  //         onProgress?.call(
  //             step, queue.length, innerIndex, service.innerCount, service.name);
  //         await _markProgress(step, innerIndex, service.name,
  //             completed: innerIndex == service.innerCount);
  //       });
  //     });
  //
  //     await _markProgress(step, service.innerCount, service.name, completed: true);
  //
  //     // Handle conditional next services
  //     if (service is ConditionalService) {
  //
  //       final next = await service.nextServices();
  //       AppLogger.e('[SyncService]: ${service.name} returned: ${next.length} Name: ${next.first.name} next services');
  //       if (next.isNotEmpty) {
  //         // Insert them immediately after the current step
  //         queue.insertAll(step + 1, next);
  //       }
  //     }
  //
  //     step++; // Move to next step in the updated queue
  //   }
  //   AppLogger.e('[SyncService]:name ${queue.first.name} length: ${queue.length}');
  //
  // }

  Future<SyncProgress> _getLastProgress() async {
    final row =
        await (db.select(db.syncProgressTable)
              ..orderBy([(t) => OrderingTerm.desc(t.stepIndex)])
              ..limit(1))
            .getSingleOrNull();
    return row ??
        SyncProgress(
          stepIndex: 0,
          innerIndex: 0,
          isCompleted: false,
          apiName: '',
          id: 0,
          updatedAt: DateTime.now(),
        );
  }

  Future<void> _markProgress(
    int stepIndex,
    int innerIndex,
    String apiName, {
    bool completed = false,
  }) async {
    await db
        .into(db.syncProgressTable)
        .insertOnConflictUpdate(
          SyncProgress(
            id: stepIndex + 1,
            apiName: apiName,
            stepIndex: stepIndex,
            innerIndex: innerIndex,
            isCompleted: completed,
            updatedAt: DateTime.now(),
          ),
        );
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

  // Future<void> startSync() async {
  //   // 1. Get last saved progress
  //   final lastProgress = await _getLastProgress();
  //
  //   // 2. Setup queue dynamically
  //   final queue = <BaseService>[];
  //   queue.addAll(services);
  //
  //   var step = lastProgress?.stepIndex ?? 0;
  //
  //   while (step < queue.length) {
  //     _throwIfCancelled();
  //
  //     final service = queue[step];
  //
  //     // If resuming same step, pick up where we left innerIndex
  //     int innerStart = (lastProgress != null && step == lastProgress.stepIndex)
  //         ? lastProgress.innerIndex
  //         : 0;
  //
  //     // 3. Execute service with retry
  //     await _retry(() async {
  //       await service.execute(innerStart, (innerIndex) async {
  //         // Update UI with progress
  //         onProgress?.call(
  //           step,
  //           queue.length,
  //           innerIndex,
  //           service.innerCount,
  //           service.name,
  //         );
  //
  //         // Save progress after each inner index processed
  //         await _markProgress(
  //           step,
  //           innerIndex,
  //           service.name,
  //           completed: innerIndex == service.innerCount,
  //         );
  //       });
  //     });
  //
  //     // 4. Mark step as completed in DB
  //     await _markProgress(
  //       step,
  //       service.innerCount,
  //       service.name,
  //       completed: true,
  //     );
  //
  //     // 5. Handle conditional (dynamic) next services
  //     if (service is ConditionalService) {
  //       final next = await service.nextServices();
  //       AppLogger.e(
  //         '[SyncService]: ${service.name} returned: ${next.length} next services',
  //       );
  //       if (next.isNotEmpty) {
  //         queue.insertAll(step + 1, next);
  //       }
  //     }
  //     // 6. Move to next step
  //     step++;
  //   }
  //
  //   AppLogger.e(
  //     '[SyncService]: Completed sync. First service: ${queue.first.name}, total: ${queue.first.innerCount}',
  //   );
  // }

  // Future<SyncProgress?> _getLastProgress() async {
  //   final row = await (db.select(db.syncProgressTable)
  //     ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
  //     ..limit(1))
  //       .getSingleOrNull();
  //
  //   if (row == null) return null;
  //
  //   return SyncProgress(
  //     id: 0,
  //     apiName: row.apiName,
  //     stepIndex: row.stepIndex,
  //     innerIndex: row.innerIndex,
  //     isCompleted: row.isCompleted,
  //     updatedAt: DateTime.now()
  //   );
  // }
  //
  //
  // Future<void> _markProgress(
  //     int stepIndex,
  //     int innerIndex,
  //     String apiName, {
  //       required bool completed,
  //     }) async {
  //   await db.into(db.syncProgressTable).insertOnConflictUpdate(
  //     SyncProgressTableCompanion(
  //       apiName: Value(apiName),
  //       stepIndex: Value(stepIndex),
  //       innerIndex: Value(innerIndex),
  //       isCompleted: Value(completed),
  //       updatedAt: Value(DateTime.now()),
  //     ),
  //   );
  // }

}
