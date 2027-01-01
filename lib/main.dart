
// import 'package:anmol/utils/global_variable.dart';
import 'package:drift/drift.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/network/native_config.dart';
import 'screens/splash_screen.dart';
import 'db_helper/database_instance.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Load environment variables
  await dotenv.load(fileName: ".env");

  // await GlobalVariable.instance.initialize();

  // Initialize database
  DatabaseInstance.instance.init();
  final database = DatabaseInstance.instance.db;



  // Initialize EasyLocalization
  await EasyLocalization.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
        Locale('te'),
        Locale('ka'),
      ],
      path: 'assets/langs', // folder containing your JSON translation files
      fallbackLocale: const Locale('en'),
      child: const ProviderScope(child: MyApp()),
    ),
  );
}


class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final provider = ref.watch(localeProvider);

    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      locale: context.locale, // from EasyLocalization
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
        // home: const Dashboard(),
      home: const SplashScreen(),
      /*initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        'dashboard': (context) => const Dashboard(),
      },*/
    );
  }
}
