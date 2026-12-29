import 'package:logger/logger.dart';


class AppLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2, // Number of method calls to show
      errorMethodCount: 5, // Number of method calls on error
      lineLength: 80, // Width of the output
      colors: true, // Colorful log messages
      printEmojis: true, // Emojis
      printTime: true, // Timestamps
    ),
  );

  static void d(String message, {String? tag}) {
    _logger.d(_format(message, tag));
  }

  static void i(String message, {String? tag}) {
    _logger.i(_format(message, tag));
  }

  static void w(String message, {String? tag}) {
    _logger.w(_format(message, tag));
  }

  static void e(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    _logger.e(_format(message, tag), error: error, stackTrace: stackTrace);
  }

  static void v(String message, {String? tag}) {
    _logger.v(_format(message, tag));
  }

  static String _format(String message, String? tag) {
    if (tag != null && tag.isNotEmpty) {
      return '[$tag] $message';
    }
    return message;
  }
}
