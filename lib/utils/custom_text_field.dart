import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String? hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final TextInputType keyboardType;
  final bool readOnly;
  final bool obscureText;
/*  final int? maxLength;
  final int? maxLines;*/
  final ValueChanged<String>? onChanged; // ✅ new


  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hintText,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.keyboardType = TextInputType.text,
    this.readOnly = false,
    this.obscureText = false,
    /*this.maxLength = 20,
    this.maxLines = 1,*/
    this.onChanged, // ✅ new
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        validator: validator,
        onTap: onTap,
        onChanged: onChanged, // ✅ will notify parent when text changes
        readOnly: readOnly,
        obscureText: obscureText,
        keyboardType: keyboardType,
 /*       maxLength: maxLength,
        maxLines: maxLines,*/
        decoration: InputDecoration(
          labelText: label,
          hintText: hintText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue, width: 1.8),
            borderRadius: BorderRadius.circular(12),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red, width: 1.2),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red, width: 1.8),
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        ),
      ),
    );
  }
}
