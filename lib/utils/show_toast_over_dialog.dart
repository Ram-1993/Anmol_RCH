import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void showToastOverDialog(BuildContext context, String message) {
  final fToast = FToast();
  fToast.init(context);

  fToast.showToast(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.0),
        color: Colors.black87,
      ),
      child: Text(message, style: const TextStyle(color: Colors.white)),
    ),
    gravity: ToastGravity.CENTER,
    toastDuration: const Duration(seconds: 2),
  );

}
