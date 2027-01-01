import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'custom_date_picker.dart';


class CustomDateTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;

  const CustomDateTextField({
    super.key,
    required this.controller,
    required this.label,
    this.initialDate,
    this.firstDate,
    this.lastDate
  });

  void _openCalendar(BuildContext context) async {
    String? date = await CustomCalendarPicker.pickDate(context, initialDate: initialDate, firstDate: firstDate, lastDate: lastDate);
    if (date != null) {
      controller.text = date;
      if (kDebugMode) {
        print("Date Selected: $date");
        // print(controller.text);
      }
    }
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
