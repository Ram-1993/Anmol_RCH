import 'dart:async';

import 'package:anmol/sync/sync_coordinator.dart';
import 'package:anmol/sync/sync_notifier.dart';
import 'package:anmol/sync/sync_progress_state.dart';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../ApiClient/dio_client.dart';
import '../db_helper/app_database.dart';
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
final syncNotifierProvider = StateNotifierProvider<SyncNotifier, SyncProgressState>((ref) {
  final db = ref.watch(appDatabaseProvider);

  final dioClient = ref.watch(dioClientProvider(RequestType.GET_NHM_DETAIL));

  final services = [
    NhmService(dioClient, db),  // getnhmdetail_test
    GetVillageDetailsService(dioClient, db), // get village details
    // GetAnmMappedWithSubCentreService(dioClient, db), // get anm mapped with sub centre
    // GetVillageWiseRecordsService(dioClient, db),    //get village wise records
    MasterVillageService(dioClient, db),    //get master village service
    MasterSubCenterService(dioClient, db),    //get master sub center service
    MasterFacilityService(dioClient, db),    //get master Facility service
    MasterBlockService(dioClient, db),    //get master Facility service
    ImmuMasterService(dioClient, db),
  ];

  final coordinator = SyncCoordinator(services: services, db: db);

  return SyncNotifier(coordinator);
});

// final syncNotifierProvider = StateNotifierProvider<SyncNotifier, SyncProgressState>((ref) {
//   final db = ref.watch(appDatabaseProvider);
//
//   final stepAsync = ref.watch(lastSyncStepProvider);
//     if (kDebugMode) {
//       print('LastValue: $stepAsync');
//     }
//   // While loading or error, return a no-op notifier
//   if (stepAsync.isLoading || stepAsync.hasError) {
//     return SyncNotifier(SyncCoordinator(services: [], db: db));
//   }
//
//   final currentStep = stepAsync.value;
//   final requestType = requestTypeForStep(currentStep);
//
//   final dioClient = ref.watch(dioClientProvider(requestType));
//
//   final services = servicesForStep(currentStep, dioClient, db);
//
//   final coordinator = SyncCoordinator(services: services, db: db);
//
//   return SyncNotifier(coordinator);
// });

// final syncNotifierProvider =
//     StateNotifierProvider<SyncNotifier, SyncProgressState>((ref) {
//       final db = ref.watch(appDatabaseProvider);
//
//       final stepAsync = ref.watch(lastSyncStepProvider);
//
//       if (stepAsync.isLoading || stepAsync.hasError) {
//         return SyncNotifier(SyncCoordinator(services: [], db: db));
//       }
//       if (kDebugMode) {
//         print('StepsAsync:: $stepAsync');
//       }
//       final currentStepString = stepAsync.value?.apiName; // assuming you return a row
//       if (kDebugMode) {
//         print('currentStepString:: $currentStepString');
//       }
//       final currentRequestType = stringToRequestType(currentStepString);
//       if (kDebugMode) {
//         print('currentRequestType:: $currentRequestType');
//       }
//       final dioClient = ref.watch(dioClientProvider(currentRequestType));
//
//       final services = buildRemainingServices(
//         currentRequestType,
//         dioClient,
//         db,
//       );
//       if (kDebugMode) {
//         print('services:: $services');
//       }
//       final coordinator = SyncCoordinator(services: services, db: db);
//
//       return SyncNotifier(coordinator);
//     });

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
  return await query.getSingleOrNull(); // returns SyncProgressTableData? (nullable)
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

// List<BaseService> buildRemainingServices({
//   required DioClient Function(RequestType) dioBuilder,
//   required AppDatabase db,
//   String? lastApiName,
// }) {
//   // Find index of last completed API
//   int startIndex = 0;
//
//   if (lastApiName != null) {
//     final foundIndex = allRequestOrder.indexWhere((e) => e.name == lastApiName);
//     if (foundIndex != -1) {
//       startIndex = foundIndex; // resume from this step
//     }
//   }
//
//   // Build all remaining services from startIndex onwards
//   final remaining = <BaseService>[];
//   for (int i = startIndex; i < allRequestOrder.length; i++) {
//     final reqType = allRequestOrder[i];
//     final dio = dioBuilder(reqType);
//     remaining.addAll(buildServicesForRequestType(reqType, dio, db));
//   }
//
//   return remaining;
// }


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

// final syncNotifierProvider =
// StateNotifierProvider<SyncNotifier, SyncProgressState>((ref) {
//   final db = ref.watch(appDatabaseProvider);
//   final stepAsync = ref.watch(lastSyncStepProvider);
//
//   if (stepAsync.isLoading || stepAsync.hasError) {
//     // If loading or error, just return a no-op
//     return SyncNotifier(SyncCoordinator(services: [], db: db));
//   }
//
//   final lastApiName = stepAsync.value?.apiName;
//
//   final remainingServices = buildRemainingServices(
//     dioBuilder: (reqType) => ref.read(dioClientProvider(reqType)),
//     db: db,
//     lastApiName: lastApiName,
//   );
//
//   final coordinator = SyncCoordinator(
//     services: remainingServices,
//     db: db,
//   );
//
//   // You can pass also the saved innerIndex, stepIndex, etc. to coordinator if needed
//   // so that it resumes inside a step.
//
//   return SyncNotifier(coordinator);
// });

List<BaseService> buildServicesForRequestType(
  RequestType type,
  DioClient dio,
  AppDatabase db,
) {
  switch (type) {
    case RequestType.GET_NHM_DETAIL:
      return [NhmService(dio, db)];
    case RequestType.GET_VILLAGE_DETAILS:
      return [GetVillageDetailsService(dio, db)];
    case RequestType.GET_VILLAGEWISE_RECORD:
      return [GetVillageWiseRecordsService(dio, db)];
    case RequestType.VILLAGE:
      return [MasterVillageService(dio, db)];
    default:
      return []; // or start over if needed
  }
}
