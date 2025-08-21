import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db_helper/app_database.dart';
import '../repository/api_repository.dart';
import '../sync/sync_notifier.dart';

final apiRepositoryProvider = Provider<ApiRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final dio = Dio();
  return ApiRepository(dio, db, ref);
});

final syncProvider = StateNotifierProvider<SyncNotifier, AsyncValue<void>>((ref) {
  final repo = ref.watch(apiRepositoryProvider);
  return SyncNotifier(repo);
});


final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase(); // only a single instance
});