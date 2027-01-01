import 'package:anmol/screens/download_report_screen.dart';
import 'package:anmol/sync/sync_progress_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:anmol/sync/syncnotifer_provider.dart';

/// Kept in case other files use it. The dialog now shows the real service name.
Map<int, String> modeNames = {
  1: "Loading ANM Details".tr(),
  2: "Loading Village Details".tr(),
  3: "Loading Village Details".tr(),
  4: "Loading Village Profile".tr(),
  5: "Loading Master Data".tr(),
  6: "Loading Master Data".tr(),
  7: "Loading Master Data".tr(),
  8: "Loading Master Data".tr(),
  9: "Loading Immunization Master Data".tr(),
  10: "Loading Counts".tr(),
  11: "ec_tracking_count".tr(),
  12: "pw_count".tr(),
  13: "pw_medical_count".tr(),
  14: "anc_count".tr(),
  15: "delivery_count".tr(),
  16: "pnc_count".tr(),
  17: "infant_count".tr(),
  18: "infant_pnc_count".tr(),
  19: "child_registration_count".tr(),
  20: "vaccination_count".tr(),
  21: "child_medical_count".tr(),
};

class SyncProgressDialog extends ConsumerStatefulWidget {
  const SyncProgressDialog({super.key});

  @override
  ConsumerState<SyncProgressDialog> createState() => _SyncProgressDialogState();
}

class _SyncProgressDialogState extends ConsumerState<SyncProgressDialog> {
  String _formatDuration(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes % 60;
    final seconds = d.inSeconds % 60;
    final milliseconds = d.inMilliseconds % 1000;

    return "${hours}h ${minutes}m ${seconds}s ${milliseconds}ms";
  }

  @override
  Widget build(BuildContext context) {
    final progress = ref.watch(syncNotifierProvider);
    final theme = Theme.of(context);

    final currentStep = progress.currentStep + 1;
    final totalSteps = progress.totalSteps == 0 ? 1 : progress.totalSteps;

    // Works whether errorMessage is String or String?
    final hasError = (progress.errorMessage ?? '').isNotEmpty;
    final isAllCompleted = progress.isCompleted && !hasError;

    return PopScope(
      // Back button only works on error / completed screens.
      // While syncing, use the Cancel button.
      canPop: hasError || isAllCompleted,
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: hasError
                ? _buildErrorView(context, theme, progress)
                : isAllCompleted
                ? _buildCompletedView(theme, progress)
                : _buildProgressView(
                    context,
                    ref,
                    progress,
                    theme,
                    currentStep,
                    totalSteps,
                  ),
          ),
        ),
      ),
    );
  }

  /// ---------------- COMPLETED VIEW ----------------
  Widget _buildCompletedView(ThemeData theme, SyncProgressState progress) {
    return Column(
      key: const ValueKey('completed'),
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.check_circle, color: Colors.green, size: 60),
        const SizedBox(height: 16),
        Text(
          "All APIs Synced Successfully!",
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.green.shade800,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Total Time: ${_formatDuration(progress.totalElapsed)}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 200),
          child: ListView(
            shrinkWrap: true,
            children: [
              for (final api in progress.completedApis)
                Text(api, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();

            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => DownloadReportScreen()),
            );
          },
          child: const Text("Close"),
        ),
      ],
    );
  }

  /// ---------------- ERROR VIEW ----------------
  Widget _buildErrorView(
    BuildContext context,
    ThemeData theme,
    SyncProgressState progress,
  ) {
    return Column(
      key: const ValueKey('error'),
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.error, color: Colors.red, size: 60),
        const SizedBox(height: 16),
        Text(
          "Sync Stopped Due To Error",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.red.shade700,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Text(
          "Failed API:",
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          progress.currentApiName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        if (progress.innerTotal > 0)
          Text("Item ${progress.innerIndex} of ${progress.innerTotal}"),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.red.shade300),
          ),
          child: Text(
            progress.errorMessage ?? '',
            style: TextStyle(color: Colors.red.shade800),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Failed API ran for: ${_formatDuration(progress.currentApiElapsed)}",
        ),
        const SizedBox(height: 12),
        Text(
          "Time before failure: ${_formatDuration(progress.totalElapsed)}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade400,
              ),
              onPressed: () => {Navigator.of(context).pop()},
              icon: const Icon(Icons.close),
              label: const Text("Close"),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () {
                // Resumes from the failed service / inner index
                ref.read(syncNotifierProvider.notifier).startSync();
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Retry").tr(),
            ),
          ],
        ),
      ],
    );
  }

  /// ---------------- PROGRESS VIEW ----------------
  Widget _buildProgressView(
    BuildContext context,
    WidgetRef ref,
    SyncProgressState progress,
    ThemeData theme,
    int currentStep,
    int totalSteps,
  ) {
    final currentName = progress.currentApiName.tr();

    return Column(
      key: const ValueKey('progress'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.sync, color: Colors.blue),
            const SizedBox(width: 8),
            Text(
              "Sync In Progress",
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          "Total Time: ${_formatDuration(progress.totalElapsed)}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(
          "Current API Time: ${_formatDuration(progress.currentApiElapsed)}",
        ),
        const SizedBox(height: 20),
        Text(
          "API $currentStep of $totalSteps",
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(value: currentStep / totalSteps, minHeight: 6),
        const SizedBox(height: 20),
        Text(
          progress.innerTotal == 0
              ? currentName
              : "$currentName ${progress.innerIndex}/${progress.innerTotal}",
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: progress.innerTotal > 0
              ? progress.innerIndex / progress.innerTotal
              : 0,
          minHeight: 6,
        ),
        const SizedBox(height: 24),
        Card(
          elevation: 2,
          child: ListTile(
            leading: const Icon(Icons.sync),
            title: Text(
              "Mode $currentStep: $currentName",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text("Syncing in progress..."),
            trailing: const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text("Completed ${progress.completedApis.length} of $totalSteps"),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 120),
          child: ListView(
            shrinkWrap: true,
            children: [
              for (final api in progress.completedApis)
                Text(api, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
            ),
            onPressed: () {
              ref.read(syncNotifierProvider.notifier).cancelSync();
              Navigator.pop(context);
            },
            icon: const Icon(Icons.cancel_outlined),
            label: const Text("Cancel Sync"),
          ),
        ),
      ],
    );
  }
}

/// Mode → Name mapping
// const Map<int, String> modeNames = {
//   1: "ec_count",
//   2: "ec_tracking_count",
//   3: "pw_count",
//   4: "pw_medical_count",
//   5: "anc_count",
//   6: "delivery_count",
//   7: "pnc_count",
//   8: "infant_count",
//   9: "infant_pnc_count",
//   10: "child_registration_count",
//   11: "vaccination_count",
//   12: "child_medical_count",
// };
//
// class SyncProgressDialog extends ConsumerStatefulWidget {
//   const SyncProgressDialog({super.key});
//
//   @override
//   ConsumerState<SyncProgressDialog> createState() =>
//       _SyncProgressDialogState();
// }
//
// class _SyncProgressDialogState
//     extends ConsumerState<SyncProgressDialog> {
//   bool _isNavigationScheduled = false;
//
//   @override
//   Widget build(BuildContext context) {
//     final progress = ref.watch(syncNotifierProvider);
//     final theme = Theme.of(context);
//
//     final currentStep = progress.currentStep + 1;
//     final totalSteps =
//     progress.totalSteps == 0 ? 1 : progress.totalSteps;
//
//     final hasError = progress.errorMessage != null;
//     final isAllCompleted =
//         progress.isCompleted && !hasError;
//
//     /// Auto navigate when completed
//     if (isAllCompleted && !_isNavigationScheduled) {
//       _isNavigationScheduled = true;
//
//       Future.delayed(const Duration(seconds: 3), () {
//         if (!context.mounted) return;
//
//         Navigator.of(context, rootNavigator: true).pop();
//         Navigator.of(context).pushReplacement(
//           MaterialPageRoute(
//             builder: (_) => const DownloadReportScreen(),
//           ),
//         );
//       });
//     }
//
//     return Dialog(
//       shape:
//       RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       insetPadding:
//       const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: AnimatedSwitcher(
//           duration: const Duration(milliseconds: 400),
//           child: hasError
//               ? _buildErrorView(context, theme, progress)
//               : isAllCompleted
//               ? _buildCompletedView(theme)
//               : _buildProgressView(
//             context,
//             ref,
//             progress,
//             theme,
//             currentStep,
//             totalSteps,
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// ---------------- COMPLETED VIEW ----------------
//   Widget _buildCompletedView(ThemeData theme) {
//     return Column(
//       key: const ValueKey('completed'),
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         const Icon(Icons.check_circle,
//             color: Colors.green, size: 60),
//         const SizedBox(height: 16),
//         Text(
//           "All APIs Synced Successfully!",
//           textAlign: TextAlign.center,
//           style: theme.textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//         const SizedBox(height: 12),
//         Text(
//           "Redirecting in 3 seconds...",
//           style: theme.textTheme.bodySmall?.copyWith(
//             color: Colors.grey.shade600,
//           ),
//         ),
//       ],
//     );
//   }
//
//   /// ---------------- ERROR VIEW ----------------
//   Widget _buildErrorView(
//       BuildContext context,
//       ThemeData theme,
//       dynamic progress) {
//     return Column(
//       key: const ValueKey('error'),
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         const Icon(Icons.error,
//             color: Colors.red, size: 60),
//         const SizedBox(height: 16),
//         Text(
//           "Sync Failed",
//           style: theme.textTheme.titleLarge?.copyWith(
//             fontWeight: FontWeight.bold,
//             color: Colors.red.shade700,
//           ),
//         ),
//         const SizedBox(height: 12),
//         Text(
//           "Failed at: ${progress.currentApiName}",
//           textAlign: TextAlign.center,
//           style: theme.textTheme.bodyMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           progress.errorMessage ?? "",
//           textAlign: TextAlign.center,
//           style: theme.textTheme.bodySmall?.copyWith(
//             color: Colors.grey.shade700,
//           ),
//         ),
//         const SizedBox(height: 24),
//
//         Row(
//           mainAxisAlignment:
//           MainAxisAlignment.spaceEvenly,
//           children: [
//             ElevatedButton.icon(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.grey.shade400,
//               ),
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               icon: const Icon(Icons.close),
//               label: const Text("Close"),
//             ),
//             ElevatedButton.icon(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue,
//               ),
//               onPressed: () {
//                 ref
//                     .read(syncNotifierProvider.notifier)
//                     .startSync();
//               },
//               icon: const Icon(Icons.refresh),
//               label: const Text("Retry"),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   /// ---------------- PROGRESS VIEW ----------------
//   Widget _buildProgressView(
//       BuildContext context,
//       WidgetRef ref,
//       dynamic progress,
//       ThemeData theme,
//       int currentStep,
//       int totalSteps,
//       ) {
//     final currentModeName =
//         modeNames[currentStep] ?? "unknown";
//
//     return Column(
//       key: const ValueKey('progress'),
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             const Icon(Icons.sync,
//                 color: Colors.blue),
//             const SizedBox(width: 8),
//             Text(
//               "Sync In Progress",
//               style: theme.textTheme.titleLarge
//                   ?.copyWith(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 20),
//
//         /// Overall Progress
//         Text(
//           "API $currentStep of $totalSteps",
//           style: const TextStyle(
//               fontWeight: FontWeight.w600),
//         ),
//         const SizedBox(height: 6),
//         LinearProgressIndicator(
//           value: currentStep / totalSteps,
//           minHeight: 6,
//         ),
//         const SizedBox(height: 20),
//
//         /// Inner Progress
//         Text(
//           'Processing item ${progress.innerIndex}/${progress.innerTotal}',
//           style: theme.textTheme.bodySmall,
//         ),
//         const SizedBox(height: 6),
//         LinearProgressIndicator(
//           value: progress.innerTotal > 0
//               ? progress.innerIndex /
//               progress.innerTotal
//               : 0,
//           minHeight: 6,
//         ),
//         const SizedBox(height: 24),
//
//         /// Current API Card
//         Card(
//           elevation: 2,
//           child: ListTile(
//             leading: const Icon(Icons.sync),
//             title: Text(
//               "Mode $currentStep: $currentModeName",
//               style: const TextStyle(
//                   fontWeight: FontWeight.bold),
//             ),
//             subtitle:
//             const Text("Syncing in progress..."),
//             trailing: const SizedBox(
//               height: 24,
//               width: 24,
//               child: CircularProgressIndicator(
//                 strokeWidth: 2,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 20),
//
//         Text(
//           "Completed ${progress.completedApis.length} of $totalSteps",
//         ),
//         const SizedBox(height: 24),
//
//         /// Cancel Button
//         Align(
//           alignment: Alignment.centerRight,
//           child: ElevatedButton.icon(
//             style: ElevatedButton.styleFrom(
//               backgroundColor:
//               Colors.red.shade400,
//             ),
//             onPressed: () {
//               ref
//                   .read(syncNotifierProvider.notifier)
//                   .cancelSync();
//               Navigator.pop(context);
//             },
//             icon: const Icon(
//                 Icons.cancel_outlined),
//             label: const Text("Cancel Sync"),
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'package:anmol/sync/syncnotifer_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import 'dart:async';
//
// import '../screens/download_report_screen.dart';
//
//
// /// Mode → Name mapping
// const Map<int, String> modeNames = {
//   1: "ec_count",
//   2: "ec_tracking_count",
//   3: "pw_count",
//   4: "pw_medical_count",
//   5: "anc_count",
//   6: "delivery_count",
//   7: "pnc_count",
//   8: "infant_count",
//   9: "infant_pnc_count",
//   10: "child_registration_count",
//   11: "vaccination_count",
//   12: "child_medical_count",
// };
//
// class SyncProgressDialog extends ConsumerStatefulWidget {
//   const SyncProgressDialog({super.key});
//
//   @override
//   ConsumerState<SyncProgressDialog> createState() => _SyncProgressDialogState();
// }
//
// class _SyncProgressDialogState extends ConsumerState<SyncProgressDialog> {
//   bool _isNavigationScheduled = false;
//
//   @override
//   Widget build(BuildContext context) {
//     final progress = ref.watch(syncNotifierProvider);
//     final theme = Theme.of(context);
//
//     final currentStep = progress.currentStep + 1;
//     final totalSteps = progress.totalSteps == 0 ? 1 : progress.totalSteps;
//     final isAllCompleted = progress.completedApis.length >= modeNames.length;
//
//     // When sync completes → wait 3 seconds → navigate
//     if (isAllCompleted && !_isNavigationScheduled) {
//       _isNavigationScheduled = true;
//
//       Future.delayed(const Duration(seconds: 3), () {
//         if (!context.mounted) return;
//
//         Navigator.of(context, rootNavigator: true).pop();
//         Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const DownloadReportScreen(),),);
//       });
//
//     }
//
//     return Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: AnimatedSwitcher(
//           duration: const Duration(milliseconds: 400),
//           child: isAllCompleted
//               ? _buildCompletedView(theme)
//               : _buildProgressView(
//                   context,
//                   ref,
//                   progress,
//                   theme,
//                   currentStep,
//                   totalSteps,
//                 ),
//         ),
//       ),
//     );
//   }
//
//   /// --- COMPLETED VIEW ---
//   Widget _buildCompletedView(ThemeData theme) {
//     return Column(
//       key: const ValueKey('completed'),
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         const Icon(Icons.check_circle, color: Colors.green, size: 60),
//         const SizedBox(height: 16),
//         Text(
//           "All APIs Synced Successfully!",
//           textAlign: TextAlign.center,
//           style: theme.textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//         const SizedBox(height: 12),
//         Text(
//           "Redirecting in 3 seconds...",
//           style: theme.textTheme.bodySmall?.copyWith(
//             color: Colors.grey.shade600,
//           ),
//         ),
//       ],
//     );
//   }
//
//   /// --- ACTIVE PROGRESS VIEW ---
//   Widget _buildProgressView(
//     BuildContext context,
//     WidgetRef ref,
//     dynamic progress,
//     ThemeData theme,
//     int currentStep,
//     int totalSteps,
//   ) {
//     final currentMode = currentStep;
//     final currentModeName = modeNames[currentMode] ?? "unknown";
//
//     return Column(
//       key: const ValueKey('progress'),
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             const Icon(Icons.sync, color: Colors.blue),
//             const SizedBox(width: 8),
//             Text(
//               "Sync In Progress",
//               style: theme.textTheme.titleLarge?.copyWith(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 20),
//
//         // Overall API progress
//         Text(
//           "API $currentStep of $totalSteps",
//           style: const TextStyle(fontWeight: FontWeight.w600),
//         ),
//         const SizedBox(height: 6),
//         LinearProgressIndicator(
//           value: currentStep / totalSteps,
//           minHeight: 6,
//           borderRadius: BorderRadius.circular(8),
//           color: Colors.blue,
//           backgroundColor: Colors.blue.shade100,
//         ),
//         const SizedBox(height: 20),
//
//         // Inner item progress
//         Text(
//           'Processing item ${progress.innerIndex}/${progress.innerTotal}',
//           style: theme.textTheme.bodySmall,
//         ),
//         const SizedBox(height: 6),
//         LinearProgressIndicator(
//           value: progress.innerTotal > 0
//               ? progress.innerIndex / progress.innerTotal
//               : 0,
//           minHeight: 6,
//           borderRadius: BorderRadius.circular(8),
//           color: Colors.green,
//           backgroundColor: Colors.green.shade100,
//         ),
//         const SizedBox(height: 24),
//
//         // Current Mode Card
//         Text(
//           "Current API Mode:",
//           style: theme.textTheme.bodyLarge?.copyWith(
//             fontWeight: FontWeight.bold,
//             color: Colors.indigo,
//           ),
//         ),
//         const SizedBox(height: 10),
//         Card(
//           elevation: 2,
//           color: Colors.blue.shade50,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: ListTile(
//             leading: const Icon(Icons.sync, color: Colors.blue, size: 28),
//             title: Text(
//               "Mode $currentMode: $currentModeName",
//               style: const TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blue,
//               ),
//             ),
//             subtitle: Text(
//               "Syncing in progress...",
//               style: TextStyle(color: Colors.blue.shade700),
//             ),
//             trailing: const SizedBox(
//               height: 24,
//               width: 24,
//               child: CircularProgressIndicator(strokeWidth: 2),
//             ),
//           ),
//         ),
//         const SizedBox(height: 16),
//
//         // Completed summary
//         Text(
//           "Completed ${progress.completedApis.length} of ${modeNames.length}",
//           style: theme.textTheme.bodyMedium?.copyWith(
//             color: Colors.grey.shade700,
//           ),
//         ),
//         const SizedBox(height: 24),
//
//         // Cancel button
//         Align(
//           alignment: Alignment.centerRight,
//           child: ElevatedButton.icon(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.red.shade400,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//             ),
//             onPressed: () {
//               ref.read(syncNotifierProvider.notifier).cancelSync();
//               Navigator.pop(context);
//             },
//             icon: const Icon(Icons.cancel_outlined),
//             label: const Text("Cancel Sync"),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
