import 'package:anmol/l10n/app_localizations.dart';
import 'package:anmol/utils/locale_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/splash_screen.dart';
import 'db_helper/database_instance.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DatabaseInstance.instance.init();
  final database = DatabaseInstance.instance.db;
  await dotenv.load(fileName: ".env");
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {


  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(localeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: provider,
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
        Locale('te'),
        Locale('ka'),
      ],
      // supportedLocales: L10n.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: SplashScreen(),
    );
  }
}
