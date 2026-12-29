import 'package:intl/intl.dart';

/// A reusable helper class for calculating age and financial year.
class AgeCalculator {
  /// Calculates age (in years) from a given DOB string in 'dd-MMM-yyyy' format.
  /// Returns `0` if input is invalid or empty.
  static int calculateAge(String dobString) {
    if (dobString.isEmpty) return 0;

    try {
      final format = DateFormat('dd-MMM-yyyy');
      final dob = format.parse(dobString);
      final today = DateTime.now();

      int age = today.year - dob.year;

      // Adjust if birthday hasn't occurred yet this year
      if (today.month < dob.month ||
          (today.month == dob.month && today.day < dob.day)) {
        age--;
      }

      return age;
    } catch (e) {
      print('⚠️ Invalid DOB format: $e');
      return 0;
    }
  }

  /// Returns detailed age as a map of years, months, and days
  static Map<String, int> calculateDetailedAge(String dobString) {
    if (dobString.isEmpty) return {'years': 0, 'months': 0, 'days': 0};

    try {
      final format = DateFormat('dd-MMM-yyyy');
      final dob = format.parse(dobString);
      final today = DateTime.now();

      int years = today.year - dob.year;
      int months = today.month - dob.month;
      int days = today.day - dob.day;

      if (days < 0) {
        final previousMonth = DateTime(today.year, today.month, 0);
        days += previousMonth.day;
        months--;
      }

      if (months < 0) {
        months += 12;
        years--;
      }

      return {'years': years, 'months': months, 'days': days};
    } catch (e) {
      print('⚠️ Invalid DOB format: $e');
      return {'years': 0, 'months': 0, 'days': 0};
    }
  }

  /// Returns the financial year for a given date.
  /// Example: April 2025 → "2025-26"
  static String getFinancialYear(DateTime date) {
    int year = date.year;
    if (date.month >= 4) {
      return "$year-${(year + 1).toString().substring(2)}";
    } else {
      return "${(year - 1)}-${year.toString().substring(2)}";
    }
  }
}
