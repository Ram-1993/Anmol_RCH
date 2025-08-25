import 'dart:convert';

import 'package:anmol/models/get_village_details_pojo.dart';
import 'package:anmol/utils/app_logger.dart';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/get_nhm_pojo.dart';
import '../models/request_pojo.dart';
import '../repository/api_repository.dart';
import '../sharedprefrence/my_secure_preferances.dart';
import '../utils/aes_util.dart';
import '../utils/custom_progress_dialog.dart';
import '../utils/progress_dialog_screen.dart';
import '../utils/progress_state.dart';
import '../utils/request_type.dart';

class SyncNotifier extends StateNotifier<AsyncValue<void>> {
  final ApiRepository _repo;

  SyncNotifier(this._repo) : super(const AsyncData(null));

  /// Safe sync method
  Future<void> startSync(
    BuildContext context,
    WidgetRef ref, {
    int startStep = 0,
  }) async {
    state = const AsyncLoading();
    final steps = RequestType.values;
    final totalApis = steps.length - startStep;

    // Safe function to update progress
    void safeUpdateProgress(int completed, int total) {
      try {
        ref.read(progressProvider.notifier).state = ProgressState(
          completed: completed,
          total: total,
        );
      } catch (_) {
        // Widget disposed, skip
      }
    }

    // Initialize progress
    safeUpdateProgress(0, totalApis);

    // Show progress dialog safely
    if (context.mounted) {
      showDialog(
        barrierDismissible: false,
        context: context,
        builder: (_) => const ProgressDialogScreen(),
      );
    }

    try {
      for (int step = 2; step < steps.length; step++) {
        if (!context.mounted) return; // Stop if widget disposed
        final type = steps[step];

        final requestBody = await _buildRequest(type);

        // Call API
        await _repo.makeRequest(type, requestBody, step);

        // Update progress safely
        safeUpdateProgress(step - startStep + 1, totalApis);
      }

      // Close loader safely
      if (context.mounted) Navigator.pop(context);

      state = const AsyncData(null);
    } catch (e, st) {
      AppLogger.e('Exception:: $e State: $st');

      if (context.mounted) Navigator.pop(context);

      // Show error dialog safely
      if (context.mounted) {
        CustomProgressDialog.showSafeDialog(
          context: context,
          ref: ref,
          builder: (_) => AlertDialog(
            title: const Text("Error"),
            content: Text(e.toString()),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
        );
      }

      state = AsyncError(e, st);
    }
  }

  /// API Endpoints
  // final Map<RequestType, String> apiEndpoints = {
  //   RequestType.GET_NHM_DETAIL: dotenv.env['GET_NHM_DETAIL'] ?? '',
  //   RequestType.GET_VILLAGE_DETAILS: dotenv.env['GET_VILLAGE_DETAILS'] ?? '',
  //   RequestType.GET_ANM_MAPPED_WITH_SUBCENTRE:
  //       dotenv.env['GET_ANM_MAPPED_WITH_SUBCENTRE'] ?? '',
  // };

  /// Build API request body
  Future<Map<String, dynamic>> _buildRequest(RequestType type) async {
    final int timeMillis = DateTime.now().millisecondsSinceEpoch;

    final anmId = await MySecurePreferences.readString('AnmId');
    final stateCode = await MySecurePreferences.readString('selectedStateCode');

    switch (type) {
      case RequestType.GET_NHM_DETAIL:
        return RequestPojo(
          keel: AESUtil.generateInput(
            timeMillis.toString(),
            jsonEncode(
              GetNHMPojo(
                anmId: anmId,
                stateCode: stateCode,
                timeStamp: '',
              ).toJson(),
            ),
          ),
          deel: AESUtil.getDeelHashKey(timeMillis.toString()),
        ).toJson();

      case RequestType.GET_VILLAGE_DETAILS:
        return RequestPojo(
          keel: AESUtil.generateInput(
            timeMillis.toString(),
            jsonEncode(
              GetVillageDetailsPojo(
                anmId: anmId,
                stateId: stateCode,
                timeStamp: '',
              ).toJson(),
            ),
          ),
          deel: AESUtil.getDeelHashKey(timeMillis.toString()),
        ).toJson();

      default:
        return {"default": true};
    }
  }

  /// Get last completed step from logs
  Future<int> getLastCompletedStep() async {
    final lastSuccessQuery = _repo.db.select(_repo.db.apiLogs)
      ..orderBy([(t) => OrderingTerm.desc(t.step)]);

    final logs = await lastSuccessQuery.get(); // fetch all
    if (logs.isEmpty) return 0;
    return logs.first.step; // latest one
  }
}

// class SyncNotifier extends StateNotifier<AsyncValue<void>> {
//   final ApiRepository _repo;
//
//   SyncNotifier(this._repo) : super(const AsyncData(null));
//
//   // Future<void> startSync(BuildContext context, WidgetRef ref, {int startStep = 0}) async {
//   //   state = const AsyncLoading();
//   //   final steps = RequestType.values;
//   //   final totalApis = steps.length - startStep;
//   //
//   //   // Initialize progress
//   //   ref.read(progressProvider.notifier).state =
//   //       ProgressState(completed: 0, total: totalApis);
//   //
//   //   // Show progress dialog ONCE
//   //   showDialog(
//   //     barrierDismissible: false,
//   //     context: context,
//   //     builder: (_) => const ProgressDialogScreen(),
//   //   );
//   //
//   //   try {
//   //     for (int step = 2; step < 4; step++) {
//   //       final type = steps[step];
//   //       // AppLogger.e('steps::type $type');
//   //
//   //       final requestBody = await _buildRequest(type);
//   //       // AppLogger.e('steps::requestBody $requestBody');
//   //
//   //       // final endpoint = apiEndpoints[type]!;
//   //       // AppLogger.e('steps::endpoint $endpoint');
//   //
//   //       // 🔥 Call API (this replaces callApi(step))
//   //       await _repo.makeRequest(type, requestBody, step);
//   //       if (!mounted) return;
//   //       // Update progress after API completes
//   //       ref.read(progressProvider.notifier).state =
//   //           ProgressState(completed: (step - startStep + 1), total: totalApis);
//   //     }
//   //
//   //     // ✅ Close loader when done
//   //     Navigator.pop(context);
//   //
//   //     state = const AsyncData(null);
//   //   } catch (e, st) {
//   //     AppLogger.e('Exception:: $e State: $st');
//   //     if (!mounted) return;
//   //     // Close loader if open
//   //     Navigator.pop(context);
//   //
//   //     // Show error dialog automatically
//   //     CustomProgressDialog.showSafeDialog(
//   //       context: context,
//   //       ref: ref,
//   //       builder: (_) => AlertDialog(
//   //         title: const Text("Error"),
//   //         content: Text(e.toString()),
//   //         actions: [
//   //           TextButton(
//   //             onPressed: () => Navigator.pop(context),
//   //             child: const Text("OK"),
//   //           ),
//   //         ],
//   //       ),
//   //     );
//   //
//   //     state = AsyncError(e, st);
//   //   }
//   // }
//   Future<void> startSync(
//     BuildContext context,
//     WidgetRef ref, {
//     int startStep = 0,
//   }) async {
//     state = const AsyncLoading();
//     final steps = RequestType.values;
//     final totalApis = steps.length - startStep;
//
//     // Safe function to update progress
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
//     // Initialize progress
//     safeUpdateProgress(0, totalApis);
//
//     // Show progress dialog safely
//     if (context.mounted) {
//       showDialog(
//         barrierDismissible: false,
//         context: context,
//         builder: (_) => const ProgressDialogScreen(),
//       );
//     }
//
//     try {
//       for (int step = 2; step < 4; step++) {
//         if (!context.mounted) return; // Stop if widget disposed
//         final type = steps[step];
//
//         final requestBody = await _buildRequest(type);
//
//         await _repo.makeRequest(type, requestBody, step);
//
//         // Update progress after API completes safely
//         safeUpdateProgress(step - startStep + 1, totalApis);
//       }
//
//       // Close loader safely
//       if (context.mounted) Navigator.pop(context);
//
//       state = const AsyncData(null);
//     } catch (e, st) {
//       AppLogger.e('Exception:: $e State: $st');
//
//       if (context.mounted) Navigator.pop(context);
//
//       // Show error dialog safely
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
//   final Map<RequestType, String> apiEndpoints = {
//     RequestType.GET_NHM_DETAIL: dotenv.env['GET_NHM_DETAIL'] ?? '',
//     RequestType.GET_VILLAGE_DETAILS: dotenv.env['GET_VILLAGE_DETAILS'] ?? '',
//     RequestType.GET_ANM_MAPPED_WITH_SUBCENTRE:
//         dotenv.env['GET_ANM_MAPPED_WITH_SUBCENTRE'] ?? '',
//   };
//
//   Future<Map<String, dynamic>> _buildRequest(RequestType type) async {
//     final int timeMillis = DateTime.now().millisecondsSinceEpoch;
//
//     final anmId = await MySecurePreferences.readString('AnmId');
//     final stateCode = await MySecurePreferences.readString('selectedStateCode');
//
//     switch (type) {
//       case RequestType.GET_NHM_DETAIL:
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
//       case RequestType.GET_VILLAGE_DETAILS:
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
//       default:
//         return {"default": true};
//     }
//   }
//
//   Future<int> getLastCompletedStep() async {
//     final lastSuccessQuery = _repo.db.select(_repo.db.apiLogs)
//       ..orderBy([(t) => OrderingTerm.desc(t.step)]);
//
//     final logs = await lastSuccessQuery.get(); // fetch all
//     if (logs.isEmpty) return 0;
//     return logs.first.step; // just take the latest one
//   }
// }
