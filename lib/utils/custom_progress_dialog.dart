import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final loadingProvider = StateProvider<bool>((ref) => false);

class CustomProgressDialog {
  /// Show progress dialog
  static void show(
    BuildContext context,
    WidgetRef ref, {
    String message = "Loading...",
  }) {
    final isLoading = ref.read(loadingProvider);

    if (!isLoading) {
      ref.read(loadingProvider.notifier).state = true;

      showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return Consumer(
            builder: (context, ref, _) {
              final isDialogVisible = ref.watch(loadingProvider);

              if (!isDialogVisible) {
                // Auto close loader when state is false
                Navigator.of(context, rootNavigator: true).pop();
              }

              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(30),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(strokeWidth: 3),
                      const SizedBox(width: 20),
                      Flexible(
                        child: Text(
                          message,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      );
    }
  }

  /// Hide progress dialog
  static void hide(WidgetRef ref) {
    ref.read(loadingProvider.notifier).state = false;
  }

  /// 🔥 New helper → Always hides loader before showing another dialog
  static Future<void> showSafeDialog({
    required BuildContext context,
    required WidgetRef ref,
    required Widget Function(BuildContext) builder,
  }) async {
    // Auto-hide progress dialog first
    hide(ref);

    // Show the new dialog
    return showDialog(context: context, builder: builder);
  }
}
