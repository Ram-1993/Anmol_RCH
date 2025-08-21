import 'package:anmol/utils/progress_dialog_screen.dart';
import 'package:anmol/utils/progress_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Future<void> startApis(BuildContext context, WidgetRef ref, int totalApis) async {
//   // Set total first
//   ref.read(progressProvider.notifier).state =
//       ProgressState(completed: 0, total: totalApis);
//
//   // Show the progress dialog ONCE
//   showDialog(
//     barrierDismissible: false,
//     context: context,
//     builder: (_) => const ProgressDialogScreen(),
//   );
//
//   for (int completed = 0; completed < totalApis; completed++) {
//     // 👉 Call API
//     await callApi(completed);
//
//     // Update progress state
//     ref.read(progressProvider.notifier).state =
//         ProgressState(completed: completed + 1, total: totalApis);
//   }
//
//   // Close the dialog when done
//   Navigator.pop(context);
// }


// void startApiProcess(BuildContext context) async {
//     int totalApis = 32;
//     int completed = 0;
//
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             return ProgressDialogScreen(
//               serviceCount: "${completed + 1}/$totalApis",
//               text1: "Processing API ${completed + 1}",
//               text2: "Please wait...",
//               timeText: "", progress: 0,
//             );
//           },
//         );
//       },
//     );
//
//     // Simulate multiple API calls
//     for (int i = 0; i < totalApis; i++) {
//       await Future.delayed(const Duration(seconds: 2)); // replace with real API
//
//       completed++;
//
//       // Update the dialog UI
//       (context as Element).markNeedsBuild();
//     }
//
//     // Close dialog when finished
//     Navigator.of(context).pop();
//   }