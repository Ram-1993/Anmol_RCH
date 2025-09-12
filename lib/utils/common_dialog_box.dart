import 'package:flutter/material.dart';

import '../main.dart';

class CommonDialogBox {
  static void showAlertDialog({
    String title = 'Error',
    required String message,
    String buttonText = 'OK',
  }) {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(buttonText),
          ),
        ],
      ),
    );
  }



}
