import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../screens/dashboard.dart';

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

  void showLanguageDialog(BuildContext context, WidgetRef ref) {
    Locale selected = context.locale;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              const Icon(Icons.language_rounded, color: Colors.green),
              const SizedBox(width: 8),
              Text(
                'select_language'.tr(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return DropdownButtonFormField<Locale>(
                value: selected,
                isExpanded: true,
                items: const [
                  DropdownMenuItem(
                    value: Locale('en'),
                    child: Text('🇬🇧 English'),
                  ),
                  DropdownMenuItem(
                    value: Locale('hi'),
                    child: Text('🇮🇳 हिंदी'),
                  ),
                  DropdownMenuItem(
                    value: Locale('te'),
                    child: Text('🇮🇳 తెలుగు'),
                  ),
                  DropdownMenuItem(
                    value: Locale('ka'),
                    child: Text('🇮🇳 ಕನ್ನಡ'),
                  ),
                ],
                onChanged: (Locale? locale) {
                  if (locale != null) {
                    setState(() => selected = locale);
                  }
                },
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text('lb_dd_cancel'.tr()),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                // SAFE ROOT CONTEXT
                final rootContext = Navigator.of(context, rootNavigator: true).context;

                // SET APP LOCALE
                rootContext.setLocale(selected);

                // UPDATE PROVIDER
                ref.read(languageProvider.notifier).state = selected;
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              child: Text('lb_deh_OK'.tr()),
            ),
          ],
        );
      },
    );
  }


  // void showLanguageDialog(BuildContext context) {
  //   Locale selected = context.locale; // <-- Initialize with current app locale
  //   showDialog(
  //     context: context,
  //     builder: (dialogContext) {
  //       return AlertDialog(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(20),
  //         ),
  //         title: Row(
  //           children: [
  //             const Icon(Icons.language_rounded, color: Colors.green),
  //             const SizedBox(width: 8),
  //             Text(
  //               'select_language'.tr(),
  //               style: const TextStyle(
  //                 fontWeight: FontWeight.bold,
  //                 fontSize: 18,
  //               ),
  //             ),
  //           ],
  //         ),
  //         content: StatefulBuilder(
  //           builder: (context, setState) {
  //             return DropdownButtonFormField<Locale>(
  //               decoration: InputDecoration(
  //                 contentPadding: const EdgeInsets.symmetric(
  //                   horizontal: 16,
  //                   vertical: 12,
  //                 ),
  //                 filled: true,
  //                 fillColor: Colors.grey.shade100,
  //                 border: OutlineInputBorder(
  //                   borderRadius: BorderRadius.circular(12),
  //                 ),
  //               ),
  //               isExpanded: true,
  //               value: selected,
  //               items: const [
  //                 DropdownMenuItem(
  //                   value: Locale('en'),
  //                   child: Text('🇬🇧 English'),
  //                 ),
  //                 DropdownMenuItem(
  //                   value: Locale('hi'),
  //                   child: Text('🇮🇳 हिंदी'),
  //                 ),
  //                 DropdownMenuItem(
  //                   value: Locale('te'),
  //                   child: Text('🇮🇳 తెలుగు'),
  //                 ),
  //                 DropdownMenuItem(
  //                   value: Locale('ka'),
  //                   child: Text('🇮🇳 ಕನ್ನಡ'),
  //                 ),
  //               ],
  //               onChanged: (Locale? locale) {
  //                 if (locale != null) {
  //                   setState(() => selected = locale);
  //                   context.setLocale(
  //                     locale,
  //                   ); // App language changes immediately
  //                 }
  //               },
  //             );
  //           },
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () => {Navigator.pop(dialogContext)},
  //
  //             child: Text('lb_dd_cancel'.tr()),
  //           ),
  //           ElevatedButton(
  //             //onPressed: () => Navigator.pop(dialogContext),
  //             onPressed: () {
  //               // ✅ Grab safe context before async (root navigator)
  //               final rootContext = Navigator.of(dialogContext).context;
  //
  //               // ✅ Set locale safely
  //               if (rootContext.mounted) {
  //                 rootContext.setLocale(selected);
  //               }
  //
  //               // Optional: Notify your provider
  //               // ref.read(ecsProviderProvider.notifier).notifyListeners();
  //
  //               Navigator.pop(dialogContext);
  //             },
  //             style: ElevatedButton.styleFrom(
  //               backgroundColor: Colors.green,
  //               foregroundColor: Colors.white,
  //               shape: RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(10),
  //               ),
  //             ),
  //             child: Text('lb_deh_OK'.tr()),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
}
