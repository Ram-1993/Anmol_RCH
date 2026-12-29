import 'package:flutter/material.dart';

class CustomDropdown<T> extends StatelessWidget {
  final String hintText;
  final List<T> items;
  final T? selectedValue;
  final Function(T?) onChanged;
  final String Function(T) itemLabel;
  final IconData icon;
  final Color? borderColor;
  final Color? fillColor;
  final double borderRadius;

  const CustomDropdown({
    super.key,
    required this.hintText,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    required this.itemLabel,
    this.icon = Icons.arrow_drop_down,
    this.borderColor,
    this.fillColor,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: fillColor ?? Colors.grey.shade100,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor ?? Colors.grey.shade400),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          isExpanded: true,
          icon: Icon(icon, color: Colors.grey.shade700),
          hint: Text(hintText, style: const TextStyle(color: Colors.grey)),
          value: selectedValue,
          items: items.map((T value) {
            return DropdownMenuItem<T>(
              value: value,
              child: Text(itemLabel(value)),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
