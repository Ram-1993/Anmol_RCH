
import 'package:intl/intl.dart';

class AgeCalculator {
  static int calculateAge(String dobString) {
    if (dobString.trim().isEmpty) return 0;

    try {
      final dob = DateFormat('dd-MMM-yyyy', 'en_US')
          .parseStrict(dobString.trim());

      final today = DateTime.now();

      if (dob.isAfter(today)) return 0;

      int age = today.year - dob.year;

      if (today.month < dob.month ||
          (today.month == dob.month && today.day < dob.day)) {
        age--;
      }

      return age;
    } catch (e) {
      print('Invalid DOB format: $e');
      return 0;
    }
  }

  static Map<String, int> calculateDetailedAge(String dobString) {
    if (dobString.trim().isEmpty) {
      return {'years': 0, 'months': 0, 'days': 0};
    }

    try {
      final dob = DateFormat('dd-MMM-yyyy', 'en_US')
          .parseStrict(dobString.trim());

      final today = DateTime.now();

      if (dob.isAfter(today)) {
        return {'years': 0, 'months': 0, 'days': 0};
      }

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
      print('Invalid DOB format: $e');
      return {'years': 0, 'months': 0, 'days': 0};
    }
  }

  static String getFinancialYear(DateTime date) {
    final year = date.year;

    if (date.month >= 4) {
      return '$year-${(year + 1).toString().substring(2)}';
    }

    return '${year - 1}-${year.toString().substring(2)}';
  }
}
