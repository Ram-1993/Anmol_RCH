import 'package:flutter/foundation.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../sync/base_service.dart';
import '../utils/app_logger.dart';

class GetMaternalDeathcasesService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetMaternalDeathcasesService(this.dioClient, this.db);

  @override
  String get name => "GET_BY_MODE";

  String? errorMessage;
  String? messageEC;

  @override
  int innerCount = 0;

  @override
  Future<void> execute(
    int startInnerIndex,
    void Function(int innerIndex) onProgress,
  ) async {
    try {
      await updateMaternalDeathStatus();
      innerCount = 1;
      onProgress(1);
    } catch (e, stack) {
      AppLogger.d('exception:outer $e', tag: name);
      AppLogger.d('stack: $stack', tag: name);

      // errorMessage = e.toString();
    }
  }

  Future<void> updateMaternalDeathStatus() async {
    try {
      final c = await db.getMaternalDeathList1();

      for (final row in c) {
        final rchId = row.data['mcts_id'] as String?;
        if (rchId != null) {
          await db.eCMaternalDeathStatus(rchId);
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error in updateMaternalDeathStatus: $e');
      }
    }
  }
}
