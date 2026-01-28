import 'package:logger/logger.dart';

/// Application logger utility
class AppLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  /// Log debug message
  static void debug(String message) {
    _logger.d(message);
  }

  /// Log info message
  static void info(String message) {
    _logger.i(message);
  }

  /// Log warning message
  static void warning(String message) {
    _logger.w(message);
  }

  /// Log error message
  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  /// Log verbose message
  static void verbose(String message) {
    _logger.v(message);
  }
}
