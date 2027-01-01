import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../db_helper/app_database.dart';
import '../notifire/DownloadReportNotifier.dart';
import '../notifire/DownloadReportState.dart';
import '../repository/ecs_repository.dart';
import '../provider/ecs_provider.dart';

/// Provide the singleton database
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

/// Provide ECS Repository
final ecsRepositoryProvider = Provider<EcsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return EcsRepository(db);
});

/// Provide ECS ChangeNotifier
final ecsProviderProvider = ChangeNotifierProvider<EcsProvider>((ref) {
  final repo = ref.read(ecsRepositoryProvider);
  return EcsProvider(repo);
});

final villageDetailsProvider =
FutureProvider<Map<String, dynamic>>((ref) async {

  final db = ref.read(appDatabaseProvider);

  return await db.getVillageDetails1();
});


final downloadReportProvider =
    StateNotifierProvider<DownloadReportNotifier, DownloadReportState>(
      (ref) => DownloadReportNotifier(),
    );


