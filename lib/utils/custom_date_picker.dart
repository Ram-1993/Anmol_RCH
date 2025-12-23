import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomCalendarPicker {
  /// Opens a bottom sheet calendar and returns selected date as String (dd/MM/yyyy)
  static Future<String?> pickDate(BuildContext context, {DateTime? initialDate, DateTime? firstDate, DateTime? lastDate}) async {
    DateTime selectedDate = initialDate ?? DateTime.now();
    DateTime firstDateGet = firstDate ?? DateTime.now();
    DateTime lastDateGet = lastDate ?? DateTime.now();

    String? result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Select Date",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              CalendarDatePicker(
                initialDate: selectedDate,
                firstDate: firstDateGet,
                lastDate: lastDateGet,
                onDateChanged: (date) {
                  selectedDate = date;
                },
              ),
              const SizedBox(height: 12),
              Container(
                margin: const EdgeInsets.only(bottom: 16.0), // bottom margin
                child: ElevatedButton(
                  onPressed: () {
                    String formatted = DateFormat('dd-MMM-yyyy').format(selectedDate);
                    // String formatted = DateFormat('yyyy-MM-dd').format(selectedDate);
                    // String formatted = DateFormat('dd-MM-yyyy').format(selectedDate);
                    Navigator.pop(context, formatted);
                  },
                  child: const Text("Select Date"),
                ),
              )

            ],
          ),
        );
      },
    );

    return result;
  }
}
