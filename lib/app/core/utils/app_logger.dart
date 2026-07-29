import 'package:flutter/foundation.dart';
import '../../config/app_config.dart';

enum LogLevel { debug, info, warning, error }

class AppLogger {
  AppLogger._();

  static bool get _canLog =>
      AppConfig.instance.enableLogging || kDebugMode;

  static void debug(String message) =>
      _log(LogLevel.debug, message);

  static void info(String message) =>
      _log(LogLevel.info, message);

  static void warning(String message, [StackTrace? st]) =>
      _log(LogLevel.warning, message, st);

  static void error(String message, [StackTrace? st]) =>
      _log(LogLevel.error, message, st);

  static void _log(
    LogLevel level,
    String message, [
    StackTrace? st,
  ]) {
    if (!_canLog) return;
    final prefix = switch (level) {
      LogLevel.debug => '🔍 [DEBUG]',
      LogLevel.info => '✅ [INFO]',
      LogLevel.warning => '⚠️ [WARN]',
      LogLevel.error => '❌ [ERROR]',
    };
    // ignore: avoid_print
    print('$prefix $message');
    if (st != null) print(st);
  }
}
