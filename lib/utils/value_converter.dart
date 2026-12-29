class ValueConverter {
  /// Convert anything to int (always returns non-null int)
  static int toInt(dynamic value) {
    if (value == null) return 0;

    if (value is int) return value;

    if (value is double) return value.toInt();

    if (value is String) {
      if (value.trim().isEmpty) return 0;
      return int.tryParse(value) ?? 0;
    }

    // Fallback
    return int.tryParse(value.toString()) ?? 0;
  }

  /// Convert anything to nullable String
  static String? toStringValue(dynamic value) {
    if (value == null) return null;
    return value.toString();
  }

  /// Convert anything to safe non-nullable String ("" on null)
  static String toSafeString(dynamic value) {
    if (value == null) return "";
    return value.toString();
  }
}
