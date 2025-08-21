import 'package:anmol/l10n/app_localizations.dart';
import 'package:anmol/screens/home_screen.dart';
import 'package:anmol/screens/state_form_screen.dart';
import 'package:anmol/screens/sync_resume_screen.dart';
import 'package:anmol/sharedprefrence/my_secure_preferances.dart';
import 'package:anmol/utils/locale_notifier.dart';
import 'package:anmol/utils/provider.dart';
import 'package:anmol/utils/start_api_process.dart';
import 'package:anmol/utils/sync_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/splash_bg.png', fit: BoxFit.cover),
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
                        text: local.select_language,

                        onPressed: () =>
                            _showLanguageDialog(context, ref, local),
                      ),
                      const SizedBox(width: 6),
                      _customButton(
                        text: local.anm_login, // Default text
                        onPressed: () async {
                          final loggedIn = await SyncState.isLoggedIn();

                          if (loggedIn) {

                            final syncNotifier = ref.read(
                              syncProvider.notifier,
                            );
                            final lastStep = await syncNotifier
                                .getLastCompletedStep();
                            await syncNotifier.startSync(context, ref, startStep: lastStep);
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
                          } else {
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

  void _showLanguageDialog(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations local,
  ) {
    Locale selected = ref.read(localeProvider);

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
                local.select_language,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 10),
                  DropdownButtonFormField<Locale>(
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
                      }
                    },
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(localeProvider.notifier)
                    .setLocale(selected); // ✅ Global update
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('OK'),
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
