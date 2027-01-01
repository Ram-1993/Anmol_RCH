/*
import 'package:flutter/material.dart';

/// Flutter replacement for the Dart-managed state and UI helpers from
/// the legacy Android GlobalVariable class.
///
/// Native JNI methods and Android security checks are not implemented here.
class GlobalVariable with WidgetsBindingObserver {
  GlobalVariable._();

  static final GlobalVariable instance = GlobalVariable._();

  // Former Java instance fields
  String? name;
  String? email;
  int maximum = 0;
  String? subcenter;
  String? village;
  String? asha;
  String? webserviceId;
  String? webservicePwd;

  // Former Java static field
  bool isSyncManually = false;

  // Locale
  String languageCode = 'en';

  // Non-secret configuration values
  String? pdsBaseUrl;
  String? baseRchUrl;
  String? ehospitalRchUrl;
  String? poshanRchUrl;
  String? napixUrl;
  String? authUrl;
  String? demoAuthUrl;

  bool _initialized = false;
  AppLifecycleState? lifecycleState;

  Future<void> initialize() async {
    if (_initialized) return;
    WidgetsBinding.instance.addObserver(this);
    _initialized = true;
  }

  bool get isInitialized => _initialized;

  void setSyncManually(bool value) => isSyncManually = value;

  String? getName() => name;
  void setName(String? value) => name = value;

  String? getEmail() => email;
  void setEmail(String? value) => email = value;

  int getMax() => maximum;
  void setMax(int value) => maximum = value;

  String? getSubcenter() => subcenter;
  void setSubcenter(String? value) => subcenter = value;

  String? getVillage() => village;
  void setVillage(String? value) => village = value;

  String? getAsha() => asha;
  void setAsha(String? value) => asha = value;

  String? getWebserviceId() => webserviceId;
  void setWebserviceId(String? value) => webserviceId = value;

  String? getWebservicePwd() => webservicePwd;
  void setWebservicePwd(String? value) => webservicePwd = value;

  String getLocaleFromLabel(String? label) {
    switch (label?.trim().toLowerCase()) {
      case 'हिंदी':
        return 'hi';
      case 'english':
        return 'en';
      case 'ಕನ್ನಡ':
        return 'kn';
      case 'తెలుగు':
        return 'te';
      default:
        return 'en';
    }
  }

  void setLocaleFromLabel(String? label) {
    languageCode = getLocaleFromLabel(label);
  }

  Locale get locale => Locale(languageCode);

  void clearDateField(TextEditingController controller) {
    controller.clear();
  }

  Future<void> showAlert(
      BuildContext context, {
        required String message,
        String title = 'Anmol',
        String buttonText = 'OK',
      }) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(buttonText),
          ),
        ],
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    lifecycleState = state;
  }

  void clearUserSession() {
    name = null;
    email = null;
    maximum = 0;
    subcenter = null;
    village = null;
    asha = null;
    webserviceId = null;
    webservicePwd = null;
    isSyncManually = false;
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _initialized = false;
  }
}*/
