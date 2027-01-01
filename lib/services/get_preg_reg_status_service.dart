import 'package:flutter/foundation.dart';

import 'package:easy_localization/easy_localization.dart';
import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../sync/base_service.dart';
import '../utils/app_logger.dart';

class GetPregregSatusService implements BaseService {
  final DioClient dioClient;
  final AppDatabase db;

  GetPregregSatusService(this.dioClient, this.db);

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
      await db.updatepregRegStatus();

      innerCount = 1;
      await onProgress(1);

    } catch (e, stack) {
      AppLogger.d('exception:outer $e', tag: name);
      AppLogger.d('stack: $stack', tag: name);

      rethrow; // fail the step so the coordinator stops and can resume
    }
  }

  @override
  void cancel() {
    // TODO: implement cancel
  }


}
