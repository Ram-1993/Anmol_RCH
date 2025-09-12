import 'package:flutter/material.dart';

import 'custom_date_picker.dart';


class CustomDateTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const CustomDateTextField({
    super.key,
    required this.controller,
    required this.label,
  });

  void _openCalendar(BuildContext context) async {
    String? date = await CustomCalendarPicker.pickDate(context);
    controller.text = date!;
    }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: true,
      onTap: () => _openCalendar(context),
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: IconButton(
          icon: const Icon(Icons.calendar_month_sharp, color: Colors.grey),
          onPressed: () => _openCalendar(context),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
