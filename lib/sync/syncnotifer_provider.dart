import 'dart:async';

import 'package:anmol/sync/sync_coordinator.dart';
import 'package:anmol/sync/sync_notifier.dart';
import 'package:anmol/sync/sync_progress_state.dart';

import 'package:drift/drift.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
import '../services/ec_reg_ count_task.dart';
import '../services/ec_reg_services.dart';
import '../services/get_abha_list_service.dart';
import '../services/get_anc_service.dart';
import '../services/get_child_pnc_service.dart';
import '../services/get_child_reg_service.dart';
import '../services/get_child_tracking_service.dart';
import '../services/get_delivery_service.dart';
import '../services/get_ec_tracking_service.dart';
import '../services/get_infant_service.dart';
import '../services/get_maternam_death_cases_service.dart';
import '../services/get_pnc_service.dart';
import '../services/get_preg_reg_status_service.dart';
import '../services/get_pw_medical_service.dart';
import '../services/get_pw_reg_service.dart';
import '../services/get_villagewise_records_service.dart';
import '../services/getvillage_details_service.dart';
import '../services/immu_master_service.dart';
import '../services/master_block_service.dart';
import '../services/master_facility_service.dart';
import '../services/master_sub_center.dart';
import '../services/master_village_service.dart';
import '../services/nhm_service.dart';
import '../utils/request_type.dart';
import 'base_service.dart';

// ✅ Database provider (singleton)
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

// ✅ DioClient provider
final dioClientProvider = Provider.family<DioClient, RequestType>((
  ref,
  requestType,
) {
  return DioClient(ref, requestType);
});

// ✅ SyncNotifier Provider
final syncNotifierProvider =
    StateNotifierProvider<SyncNotifier, SyncProgressState>((ref) {
      final db = ref.watch(appDatabaseProvider);

      final dioClient = ref.watch(
        dioClientProvider(RequestType.GET_NHM_DETAIL),
      );

      final services = [
        NhmService(dioClient, db),
        // getnhmdetail_test
        GetVillageDetailsService(dioClient, db),
        // get village details
        MasterVillageService(dioClient, db),
        //get master village service
        MasterSubCenterService(dioClient, db),
        //get master sub center service
        MasterFacilityService(dioClient, db),
        //get master Facility service
        MasterBlockService(dioClient, db),
        //get master Facility service
        ImmuMasterService(dioClient, db),
        // Get Immu Master services
        EcReqCountService(dioClient, db),
        // Get ECReqCount services,  GET_SERVER_REGISTRATION_COUNT
        ECRegService(dioClient, db),
        // mode 1        GET_BY_MODE
        GetEcTrackingService(dioClient, db),
        // mode 2
        GetPwRegService(dioClient, db),
        //mode 3
        GetPwMedicalService(dioClient, db),
        // mode 4
        GetANCService(dioClient, db),
        // mode 5
        GetDeliveryService(dioClient, db),
        // mode 6
        GetInfantService(dioClient, db),
        // mode 7
        GetPNCService(dioClient, db),
        // mode 8
        GetChildPncService(dioClient, db),
        // mode 12
        GetChildRegService(dioClient, db),
        // mode 9
        GetChildTrackingService(dioClient, db),
        // mode 10
        GetAbhaListService(dioClient, db),
        //   mode 14
        GetPregregSatusService(dioClient, db),
        GetMaternalDeathcasesService(dioClient, db),
      ];

      final coordinator = SyncCoordinator(services: services, db: db);

      return SyncNotifier(coordinator);
    });

List<RequestType> allRequestOrder = [
  RequestType.GET_NHM_DETAIL,
  RequestType.GET_VILLAGE_DETAILS,
  RequestType.GET_VILLAGEWISE_RECORD,
  RequestType.VILLAGE,
];

final lastSyncStepProvider = FutureProvider<SyncProgress?>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  return await fetchLastSyncProgress(db);
});

Future<SyncProgress?> fetchLastSyncProgress(AppDatabase db) async {
  // Build the query: order by updatedAt descending, take only 1 row
  final query = db.select(db.syncProgressTable)
    ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
    ..limit(1);
  // You can safely use getSingleOrNull() now, because LIMIT 1 ensures max 1 row
  return await query
      .getSingleOrNull(); // returns SyncProgressTableData? (nullable)
}

RequestType stringToRequestType(String? apiName) {
  if (apiName == null) return RequestType.GET_NHM_DETAIL; // fallback
  try {
    return RequestType.values.firstWhere(
      (e) => e.name == apiName, // match by enum name
      orElse: () => RequestType.GET_NHM_DETAIL, // safe fallback
    );
  } catch (_) {
    return RequestType.GET_NHM_DETAIL;
  }
}

List<BaseService> buildRemainingServices(
  RequestType current,
  DioClient dio,
  AppDatabase db,
) {
  // define the master list of all services in the correct order
  final all = [
    RequestType.GET_NHM_DETAIL,
    RequestType.GET_VILLAGE_DETAILS,
    RequestType.GET_VILLAGEWISE_RECORD,
    RequestType.VILLAGE,
  ];

  // find where we are in that list
  final startIndex = all.indexOf(current);
  if (startIndex == -1) return [];

  final remaining = all.sublist(startIndex);

  // map each remaining request type to the actual service
  return remaining.map((type) {
    switch (type) {
      case RequestType.GET_NHM_DETAIL:
        return NhmService(dio, db);
      case RequestType.GET_VILLAGE_DETAILS:
        return GetVillageDetailsService(dio, db);
      case RequestType.GET_VILLAGEWISE_RECORD:
        return GetVillageWiseRecordsService(dio, db);
      case RequestType.VILLAGE:
        return MasterVillageService(dio, db);
      default:
        throw StateError('Unhandled RequestType: $type');
    }
  }).toList();
}
