import 'package:anmol/screens/dashboard.dart';
import 'package:anmol/screens/setpindialog.dart';
import 'package:anmol/screens/state_form_screen.dart';

import 'package:anmol/utils/sync_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/network/native_config.dart';
import '../sync/sync_progress_screen.dart';
import '../sync/syncnotifer_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {

  Future<bool>? _loginStatusFuture;
  bool _isHandlingLogin = false;

  @override
  void initState() {
    super.initState();

    // Read login status in the background.
    // This avoids starting the read after the button is clicked.
    _loginStatusFuture = SyncState.isLoggedIn();

    testNativeConnection();
  }

  Future<void> testNativeConnection() async {
    try {
      if (kDebugMode) {
        print('Native X: ${NativeConfig.getX()}');
        print('Native Y: ${NativeConfig.getY()}');
        print('NAPIX URL: ${NativeConfig.getBaseRchUrl()}');
        print('NAPIX shapin: ${NativeConfig.getSha256Pin()}');
      }

    } catch (e) {
      if (kDebugMode) {
        print('Native connection error: $e');
      }
    }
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
                        onPressed: _handleAnmLogin,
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
                initialValue: selected,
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
        backgroundColor: Colors.white.withValues(alpha: 0.9),
        foregroundColor: Colors.black,
        fixedSize: const Size(160, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }



  Future<void> _handleAnmLogin() async {
    if (_isHandlingLogin || !mounted) return;

    _isHandlingLogin = true;

    try {
      // Use the background-preloaded result on first click.
      // Future clicks read the latest login status.
      final loginFuture = _loginStatusFuture;
      _loginStatusFuture = null;

      final loggedIn = await (loginFuture ?? SyncState.isLoggedIn());

      if (!mounted) return;

      // 1. OTP Login
      if (!loggedIn) {
        await showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            backgroundColor: const Color(0xFF7fa124),
            content: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 200),
              child: const StateFormWidget(),
            ),
          ),
        );

        return;
      }

      // 2. Check FTD completion
      final ftdCompleted = await SyncState.isFtdCompleted();

      if (!mounted) return;

      if (!ftdCompleted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const SyncProgressDialog(),
        );

        await ref.read(syncNotifierProvider.notifier).startSync();
        return;
      }

      // 3. Check PIN status
      final pinSet = await SyncState.isPinSet();

      if (!mounted) return;

      if (!pinSet) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const SetPinDialog(),
        );

        return;
      }

      // 4. Navigate to Dashboard
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const Dashboard(),
        ),
            (route) => false,
      );

    } catch (e, stackTrace) {
      debugPrint('ANM Login Error: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to process login. Please try again.'),
          ),
        );
      }
    } finally {
      _isHandlingLogin = false;
    }
  }


}
