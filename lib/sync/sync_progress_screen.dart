import 'package:anmol/screens/dashboard.dart';
import 'package:anmol/sync/syncnotifer_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dart:async';

/// Mode → Name mapping
const Map<int, String> modeNames = {
  1: "ec_count",
  2: "ec_tracking_count",
  3: "pw_count",
  4: "pw_medical_count",
  5: "anc_count",
  6: "delivery_count",
  7: "pnc_count",
  8: "infant_count",
  9: "infant_pnc_count",
  10: "child_registration_count",
  11: "vaccination_count",
  12: "child_medical_count",
};

class SyncProgressDialog extends ConsumerStatefulWidget {
  const SyncProgressDialog({super.key});

  @override
  ConsumerState<SyncProgressDialog> createState() => _SyncProgressDialogState();
}

class _SyncProgressDialogState extends ConsumerState<SyncProgressDialog> {
  bool _isNavigationScheduled = false;

  @override
  Widget build(BuildContext context) {
    final progress = ref.watch(syncNotifierProvider);
    final theme = Theme.of(context);

    final currentStep = progress.currentStep + 1;
    final totalSteps = progress.totalSteps == 0 ? 1 : progress.totalSteps;
    final isAllCompleted = progress.completedApis.length >= modeNames.length;

    // When sync completes → wait 3 seconds → navigate
    if (isAllCompleted && !_isNavigationScheduled) {
      _isNavigationScheduled = true;

      Future.delayed(const Duration(seconds: 3), () {
        if (!mounted) return;

        // Ensure navigation waits for dialog close
        WidgetsBinding.instance.addPostFrameCallback((_) {
          // Close the dialog safely
          Navigator.of(context, rootNavigator: true).pop();

          // Navigate safely after pop completes
          Future.microtask(() {
            if (!mounted) return;
            Navigator.of(context, rootNavigator: true).pushReplacement(
              MaterialPageRoute(builder: (_) => const Dashboard()),
            );
          });
        });
      });
    }

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: isAllCompleted
              ? _buildCompletedView(theme)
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
    );
  }

  /// --- COMPLETED VIEW ---
  Widget _buildCompletedView(ThemeData theme) {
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
          "Redirecting in 3 seconds...",
          style: theme.textTheme.bodySmall?.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  /// --- ACTIVE PROGRESS VIEW ---
  Widget _buildProgressView(
    BuildContext context,
    WidgetRef ref,
    dynamic progress,
    ThemeData theme,
    int currentStep,
    int totalSteps,
  ) {
    final currentMode = currentStep;
    final currentModeName = modeNames[currentMode] ?? "unknown";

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
        const SizedBox(height: 20),

        // Overall API progress
        Text(
          "API $currentStep of $totalSteps",
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: currentStep / totalSteps,
          minHeight: 6,
          borderRadius: BorderRadius.circular(8),
          color: Colors.blue,
          backgroundColor: Colors.blue.shade100,
        ),
        const SizedBox(height: 20),

        // Inner item progress
        Text(
          'Processing item ${progress.innerIndex}/${progress.innerTotal}',
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: progress.innerTotal > 0
              ? progress.innerIndex / progress.innerTotal
              : 0,
          minHeight: 6,
          borderRadius: BorderRadius.circular(8),
          color: Colors.green,
          backgroundColor: Colors.green.shade100,
        ),
        const SizedBox(height: 24),

        // Current Mode Card
        Text(
          "Current API Mode:",
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          elevation: 2,
          color: Colors.blue.shade50,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ListTile(
            leading: const Icon(Icons.sync, color: Colors.blue, size: 28),
            title: Text(
              "Mode $currentMode: $currentModeName",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            subtitle: Text(
              "Syncing in progress...",
              style: TextStyle(color: Colors.blue.shade700),
            ),
            trailing: const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Completed summary
        Text(
          "Completed ${progress.completedApis.length} of ${modeNames.length}",
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 24),

        // Cancel button
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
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
// class SyncProgressDialog extends ConsumerWidget {
//   const SyncProgressDialog({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final progress = ref.watch(syncNotifierProvider);
//
//     return Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(26),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// Current API progress
//             Text(
//               'API ${progress.currentStep + 1}/${progress.totalSteps}: '
//                   'Mode ${progress.currentStep + 1} → ${progress.currentApiName}',
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//
//             LinearProgressIndicator(
//               value: (progress.currentStep + 1) /
//                   (progress.totalSteps == 0 ? 1 : progress.totalSteps),
//             ),
//             const SizedBox(height: 16),
//
//             /// Inner items progress
//             Text(
//               'Processing item ${progress.innerIndex}/${progress.innerTotal}',
//             ),
//             LinearProgressIndicator(
//               value: progress.innerTotal > 0
//                   ? progress.innerIndex / progress.innerTotal
//                   : 0,
//             ),
//             const SizedBox(height: 16),
//
//             /// Completed + Pending APIs
//             const Text(
//               "API Sync Progress:",
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blue,
//               ),
//             ),
//             const SizedBox(height: 8),
//
//             SizedBox(
//               height: 10,
//               child: ListView.separated(
//                 shrinkWrap: true,
//                 itemCount: modeNames.length,
//                 separatorBuilder: (_, __) => const Divider(height: 4),
//                 itemBuilder: (context, index) {
//                   final mode = index + 1;
//                   final name = modeNames[mode] ?? "unknown";
//
//                   final isCompleted =
//                   progress.completedApis.contains(mode.toString());
//
//                   return Row(
//                     children: [
//                       Icon(
//                         isCompleted
//                             ? Icons.check_circle
//                             : Icons.hourglass_bottom,
//                         color: isCompleted ? Colors.green : Colors.orange,
//                         size: 18,
//                       ),
//                       const SizedBox(width: 6),
//                       Expanded(
//                         child: Text(
//                           "Mode $mode: $name",
//                           style: TextStyle(
//                             color: isCompleted ? Colors.green : Colors.black,
//                             fontWeight: isCompleted
//                                 ? FontWeight.bold
//                                 : FontWeight.normal,
//                           ),
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ),
//
//             const SizedBox(height: 16),
//
//             /// Cancel button
//             ElevatedButton(
//               onPressed: () {
//                 ref.read(syncNotifierProvider.notifier).cancelSync();
//                 Navigator.pop(context);
//               },
//               child: const Text("Cancel Sync"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
