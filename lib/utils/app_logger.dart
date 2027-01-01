import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// Logging is fully disabled in release builds (no string work, no console
/// I/O). In debug a lean printer is used instead of the heavy PrettyPrinter
/// (which builds a stack trace on every call).
class AppLogger {
  static final Logger _logger = Logger(
    level: kReleaseMode ? Level.off : Level.debug,
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      printTime: false,
    ),
  );

  static void d(String message, {String? tag}) {
    if (kReleaseMode) return;
    _logger.d(_format(message, tag));
  }

  static void i(String message, {String? tag}) {
    if (kReleaseMode) return;
    _logger.i(_format(message, tag));
  }

  static void w(String message, {String? tag}) {
    if (kReleaseMode) return;
    _logger.w(_format(message, tag));
  }

  static void e(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    if (kReleaseMode) return;
    _logger.e(_format(message, tag), error: error, stackTrace: stackTrace);
  }

  static void v(String message, {String? tag}) {
    if (kReleaseMode) return;
    _logger.v(_format(message, tag));
  }

  static String _format(String message, String? tag) {
    if (tag != null && tag.isNotEmpty) {
      return '[$tag] $message';
    }
    return message;
  }
}
