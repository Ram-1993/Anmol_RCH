import 'package:anmol/screens/state_form_screen.dart';

import 'package:anmol/utils/sync_state.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../sync/sync_progress_screen.dart';
import '../sync/syncnotifer_provider.dart';


class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final local = AppLocalizations.of(context)!;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/splash_bg.png', fit: BoxFit.fill),
          Padding(
            padding: const EdgeInsets.all(6.0),
            child: Column(
              children: [
                const Spacer(),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _customButton(
                        text: 'select_language'.tr(),

                        onPressed: () => _showLanguageDialog(context, ref),
                      ),
                      const SizedBox(width: 6),
                      _customButton(
                        text: 'anm_login'.tr(), // Default text
                        onPressed: () async {
                          // Navigator.pushNamed(context, "dashboard");

                          final loggedIn = await SyncState.isLoggedIn();
                          final syncState = ref.read(syncNotifierProvider);

                          if (loggedIn) {
                            // if (syncState.isSyncing) {
                            //   // Sync is already running
                            //   ScaffoldMessenger.of(context).showSnackBar(
                            //     const SnackBar(content: Text("Sync is already in progress.")),
                            //   );
                            //   return;
                            // }

                            if (syncState.isCompleted=='1') {
                              // Optional: Prevent starting again
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("All APIs are already synced.")),
                              );
                              return;
                            }

                            // Start sync
                            ref.read(syncNotifierProvider.notifier).startSync();

                            // Show dialog for progress
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => const SyncProgressDialog(),
                            );
                          }

                          // if (loggedIn) {
                          //
                          //   ref.read(syncNotifierProvider.notifier).startSync();
                          //   showDialog(
                          //     context: context,
                          //     barrierDismissible: false, // User cannot dismiss by tapping outside
                          //     builder: (_) => const SyncProgressDialog(),
                          //   );
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(builder: (context) => SyncProgressScreen()),
                            // );
                            // final syncNotifier = ref.read(syncProvider(RequestType.GET_NHM_DETAIL).notifier);
                            // final lastStep = await syncNotifier.getLastCompletedStep();
                            // // await syncNotifier.startSync(startStep: lastStep);
                            // await syncNotifier.startSync(context, ref, startStep: lastStep);
                            // await syncNotifier.startSync(startStep: lastStep);

                            // final lastStep = await SyncState.getLastStep();
                            // final totalSteps = await SyncState.getTotalSteps();

                            // if (lastStep < totalSteps) {
                            //   // Change button label to Continue
                            //   // final step = await SyncState.getProgress();
                            //   await ref.read(userRepositoryProvider).startSyncProcess(startFromStep: totalSteps);
                            //   // Navigator.push(
                            //   //   context,
                            //   //   MaterialPageRoute(
                            //   //     builder: (_) => SyncResumeScreen(startFrom: lastStep),
                            //   //   ),
                            //   // );
                            // }
                            // else {
                            //   // Sync completed → Go to home screen
                            //   Navigator.pushReplacement(
                            //     context,
                            //     MaterialPageRoute(builder: (_) => HomeScreen()),
                            //   );
                            // }
                          // }
                          else {
                            // Fresh OTP flow
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) => AlertDialog(
                                backgroundColor: Color(0xFF7fa124),
                                content: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 200,
                                  ),
                                  child: const StateFormWidget(),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Last Login : Not logged in yet (V 1.0.19)',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, WidgetRef ref) {
    Locale selected = context.locale; // <-- Initialize with current app locale
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              const Icon(Icons.language, color: Colors.blueAccent),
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
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                isExpanded: true,
                value: selected,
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
                    context.setLocale(
                      locale,
                    ); // App language changes immediately
                  }
                },
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('lb_dd_cancel'.tr()),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text('lb_deh_OK'.tr()),
            ),
          ],
        );
      },
    );
  }

  Widget _customButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      label: Text(
        text,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        softWrap: false,
        style: TextStyle(fontSize: 14),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white.withOpacity(0.9),
        foregroundColor: Colors.black,
        fixedSize: const Size(160, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
