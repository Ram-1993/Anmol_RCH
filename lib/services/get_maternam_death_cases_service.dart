import 'package:flutter/foundation.dart';

import 'package:easy_localization/easy_localization.dart';
import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../sync/base_service.dart';
import '../utils/app_logger.dart';

class GetMaternalDeathcasesService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetMaternalDeathcasesService(this.dioClient, this.db);

  @override
  String get name => 'lb_ma_lrcs'.tr();
  String get tag => "GET_BY_MODE";

  String? errorMessage;
  String? messageEC;

  @override
  int innerCount = 0;

  @override
  Future<void> execute(
    int startInnerIndex,
    Future<void> Function(int innerIndex) onProgress,
  ) async {
    try {
      await updateMaternalDeathStatus();
      innerCount = 1;
      await onProgress(1);
    } catch (e, stack) {
      AppLogger.d('exception:outer $e', tag: name);
      AppLogger.d('stack: $stack', tag: name);

      rethrow; // fail the step so the coordinator stops and can resume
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
      rethrow;
    }
  }

  @override
  void cancel() {
    // TODO: implement cancel
  }
}
