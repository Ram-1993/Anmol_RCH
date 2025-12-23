import 'package:flutter/material.dart';

/// Created By Nawab Singh Koli
class TextFormFieldCustomized extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final Widget? prefixIcon;   // 👈 added
  final Widget? suffixIcon;   // 👈 added
  final bool readOnly;
  final VoidCallback? onTap;

  const TextFormFieldCustomized({
    super.key,
    required this.label,
    required this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.readOnly = false,
    this.onTap
  });


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      readOnly: readOnly,
      onTap: onTap,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        prefixIcon: prefixIcon,   // 👈 use it
        suffixIcon: suffixIcon,   // 👈 use it
      ),
    );
  }
}
