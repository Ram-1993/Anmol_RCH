import 'package:intl/intl.dart';
class DateUtilsHelper {
  static final DateFormat apiFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat displayFormat = DateFormat('dd-MM-yyyy');

  /// API (yyyy-MM-dd) → UI (dd-MM-yyyy)
  static String apiToDisplay(String? apiDate) {
    if (apiDate == null || apiDate.isEmpty) return '';
    try {
      final date = apiFormat.parse(apiDate);
      return displayFormat.format(date);
    } catch (_) {
      return '';
    }
  }

  /// UI (dd-MM-yyyy) → API (yyyy-MM-dd)
  static String displayToApi(String? displayDate) {
    if (displayDate == null || displayDate.isEmpty) return '';
    try {
      final date = displayFormat.parse(displayDate);
      return apiFormat.format(date);
    } catch (_) {
      return '';
    }
  }
}

/*
class DateUtilsHelper {
  // Define common date formats
  static final DateFormat apiFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat displayFormat = DateFormat('dd-MM-yyyy');

  /// Parse a date string into DateTime safely
  static DateTime? parse(String? dateString, {DateFormat? format}) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      return (format ?? displayFormat).parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Format a DateTime object to a String for API (yyyy-MM-dd)
  static String? toApiString(DateTime? date) {
    if (date == null) return null;
    return apiFormat.format(date);
  }

  /// Format a DateTime object to a String for UI (dd-MM-yyyy)
  static String? toDisplayString(DateTime? date) {
    if (date == null) return null;
    return displayFormat.format(date);
  }

  /// Convert from display string → API string directly
  static String? displayToApi(String? dateString) {
    final date = parse(dateString);
    return date != null ? toApiString(date) : null;
  }
}
*/
