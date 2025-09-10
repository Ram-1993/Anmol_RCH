import 'package:anmol/sync/syncnotifer_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class SyncProgressDialog extends ConsumerWidget {
  const SyncProgressDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(syncNotifierProvider);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'API ${progress.currentStep + 1}/34: ${progress.currentApiName}',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            LinearProgressIndicator(
              value: (progress.currentStep + 1) / (progress.totalSteps == 0 ? 1 : progress.totalSteps),
            ),
            SizedBox(height: 16),
            Text('Processing item ${progress.innerIndex}/${progress.innerTotal}'),
            LinearProgressIndicator(
              value: progress.innerTotal > 0 ? progress.innerIndex / progress.innerTotal : 0,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.read(syncNotifierProvider.notifier).cancelSync();
                Navigator.pop(context);
              },
              child: Text("Cancel Sync"),
            ),
          ],
        ),
      ),
    );
  }
}

