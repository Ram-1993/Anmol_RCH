// import 'dart:convert';
//
// import 'package:anmol/models/get_village_details_pojo.dart';
// import 'package:anmol/models/get_village_wise_record_pojo.dart';
// import 'package:anmol/utils/app_logger.dart';
// import 'package:drift/drift.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../models/get_nhm_pojo.dart';
// import '../models/get_urban_village_details_pojo.dart';
// import '../models/request_pojo.dart';
// import '../repository/api_repository.dart';
// import '../sharedprefrence/my_secure_preferances.dart';
// import '../utils/aes_util.dart';
// import '../utils/custom_progress_dialog.dart';
// import '../utils/progress_dialog_screen.dart';
// import '../utils/progress_state.dart';
// import '../utils/request_type.dart';
//
// class SyncNotifier extends StateNotifier<AsyncValue<void>> {
//   final ApiRepository _repo;
//
//   SyncNotifier(this._repo) : super(const AsyncData(null));
//
//   /// Safe sync method
//   Future<void> startSync(
//     BuildContext context,
//     WidgetRef ref, {
//     int startStep = 0,
//   }) async {
//     // Reset state before starting
//     state = const AsyncLoading();
//     ref.read(progressProvider.notifier).state = ProgressState(
//       completed: 0,
//       total: 0,
//     );
//
//     final steps = RequestType.values;
//     final totalApis = steps.length - startStep;
//
//     void safeUpdateProgress(int completed, int total) {
//       try {
//         ref.read(progressProvider.notifier).state = ProgressState(
//           completed: completed,
//           total: total,
//         );
//       } catch (_) {
//         // Widget disposed, skip
//       }
//     }
//
//     safeUpdateProgress(0, totalApis);
//
//     if (!context.mounted) return;
//
//     await showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (_) => ProgressDialogScreen(),
//     );
//
//     try {
//       for (int step = startStep; step < steps.length; step++) {
//         if (!context.mounted) return;
//
//         final type = steps[step];
//         final requestBody = await _buildRequest(type);
//
//         await _repo.makeRequest(type, requestBody, step);
//
//         safeUpdateProgress(step - startStep + 1, totalApis);
//       }
//
//       if (context.mounted) Navigator.pop(context); // Close loader
//       state = const AsyncData(null);
//     } catch (e, st) {
//       AppLogger.e('Exception:: $e State: $st');
//
//       if (context.mounted) Navigator.pop(context);
//
//       if (context.mounted) {
//         CustomProgressDialog.showSafeDialog(
//           context: context,
//           ref: ref,
//           builder: (_) => AlertDialog(
//             title: const Text("Error"),
//             content: Text(e.toString()),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text("OK"),
//               ),
//             ],
//           ),
//         );
//       }
//
//       state = AsyncError(e, st);
//     }
//   }
//
//   /// API Endpoints
//   // final Map<RequestType, String> apiEndpoints = {
//   //   RequestType.GET_NHM_DETAIL: dotenv.env['GET_NHM_DETAIL'] ?? '',
//   //   RequestType.GET_VILLAGE_DETAILS: dotenv.env['GET_VILLAGE_DETAILS'] ?? '',
//   //   RequestType.GET_ANM_MAPPED_WITH_SUBCENTRE:
//   //       dotenv.env['GET_ANM_MAPPED_WITH_SUBCENTRE'] ?? '',
//   // };
//
//   /// Build API request body
//   Future<Map<String, dynamic>> _buildRequest(RequestType type) async {
//     final int timeMillis = DateTime.now().millisecondsSinceEpoch;
//
//     final anmId = await MySecurePreferences.readString('AnmId');
//     final stateCode = await MySecurePreferences.readString('selectedStateCode');
//
//     switch (type) {
//       case RequestType.GET_NHM_DETAIL: // get  nhm details
//         return RequestPojo(
//           keel: AESUtil.generateInput(
//             timeMillis.toString(),
//             jsonEncode(
//               GetNHMPojo(
//                 anmId: anmId,
//                 stateCode: stateCode,
//                 timeStamp: '',
//               ).toJson(),
//             ),
//           ),
//           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
//         ).toJson();
//
//       case RequestType.GET_VILLAGE_DETAILS: // get village details
//         return RequestPojo(
//           keel: AESUtil.generateInput(
//             timeMillis.toString(),
//             jsonEncode(
//               GetVillageDetailsPojo(
//                 anmId: anmId,
//                 stateId: stateCode,
//                 timeStamp: '',
//               ).toJson(),
//             ),
//           ),
//           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
//         ).toJson();
//
//       case RequestType
//           .GET_ANM_MAPPED_WITH_SUBCENTRE: // get anm mapped with sub centre
//         return RequestPojo(
//           keel: AESUtil.generateInput(
//             timeMillis.toString(),
//             jsonEncode(
//               GetUrbanVillageDetailsPojo(
//                 anmId: anmId,
//                 stateId: stateCode,
//               ).toJson(),
//             ),
//           ),
//           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
//         ).toJson();
//
//       case RequestType.GET_VILLAGEWISE_RECORD: // get village wise record
//
//
//
//         return RequestPojo(
//           keel: AESUtil.generateInput(
//             timeMillis.toString(),
//             jsonEncode(
//               GetVillageWiseRecordPojo(
//                 anmId: anmId,
//                 stateCode: stateCode,
//                 districtCode: stateCode,
//                 villageCode: '',
//                 healthBlockCode: '',
//                 healthFacilityCode: '',
//                 healthSubfacilityCode: '',
//               ).toJson(),
//             ),
//           ),
//           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
//         ).toJson();
//
//       case RequestType.WSmaster_HealthVillage:
//         return RequestPojo(
//           keel: AESUtil.generateInput(
//             timeMillis.toString(),
//             jsonEncode(
//               GetUrbanVillageDetailsPojo(
//                 anmId: anmId,
//                 stateId: stateCode,
//               ).toJson(),
//             ),
//           ),
//           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
//         ).toJson();
//
//       case RequestType.WSmaster_HealthSubfacility:
//         return RequestPojo(
//           keel: AESUtil.generateInput(
//             timeMillis.toString(),
//             jsonEncode(
//               GetUrbanVillageDetailsPojo(
//                 anmId: anmId,
//                 stateId: stateCode,
//               ).toJson(),
//             ),
//           ),
//           deel: AESUtil.getDeelHashKey(timeMillis.toString()),
//         ).toJson();
//
//       default:
//         return {"default": true};
//     }
//   }
//
//   /// Get last completed step from logs
//   Future<int> getLastCompletedStep() async {
//     final lastSuccessQuery = _repo.db.select(_repo.db.apiLogs)
//       ..orderBy([(t) => OrderingTerm.desc(t.step)]);
//
//     final logs = await lastSuccessQuery.get(); // fetch all
//     if (logs.isEmpty) return 0;
//     return logs.first.step; // latest one
//   }
// }
