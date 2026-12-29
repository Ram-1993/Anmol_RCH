import 'package:anmol/utils/request_type.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../repository/api_repository.dart';
import '../sync/sync_notifier.dart';

// final databaseProvider = Provider<AppDatabase>((ref) {
//   return AppDatabase();
// });
//
//
// final dioClientProvider = Provider.family<DioClient, RequestType>((ref, requestType) {
//   return DioClient(ref, requestType);
// });
//
// final apiRepositoryProvider = Provider<ApiRepository>((ref) {
//   final db = ref.watch(databaseProvider);
//   final dioClient = ref.watch(dioClientProvider(RequestType.data));
//   return ApiRepository(dioClient, db, ref);
// });
//
// final syncProvider = StateNotifierProvider<SyncNotifier, AsyncValue<void>>((ref) {
//   final repo = ref.watch(apiRepositoryProvider);
//   return SyncNotifier(repo);
// });

// ✅ Database Provider (no change)
// final databaseProvider = Provider<AppDatabase>((ref) {
//   return AppDatabase();
// });

// ✅ DioClient as family
// final dioClientProvider = Provider.family<DioClient, RequestType>((
//   ref,
//   requestType,
// ) {
//   return DioClient(ref, requestType);
// });

// ✅ ApiRepository as family
// final apiRepositoryProvider = Provider.family<ApiRepository, RequestType>((
//   ref,
//   requestType,
// ) {
//   final db = ref.watch(databaseProvider);
//   final dioClient = ref.watch(dioClientProvider(requestType));
//   return ApiRepository(dioClient, db, ref);
// });

// ✅ SyncNotifier as family
// final syncProvider =
//     StateNotifierProvider.family<SyncNotifier, AsyncValue<void>, RequestType>((
//       ref,
//       requestType,
//     ) {
//       final repo = ref.watch(apiRepositoryProvider(requestType));
//       return SyncNotifier(repo);
//     });
