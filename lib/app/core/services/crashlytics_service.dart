import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../config/app_config.dart';
import '../utils/app_logger.dart';

/// Crash reporting wrapper (Firebase-ready stub).
class CrashlyticsService {
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    if (!AppConfig.instance.enableCrashlytics) {
      AppLogger.info('Crashlytics disabled for this environment');
      return;
    }
    _initialized = true;
    AppLogger.info('CrashlyticsService initialized');
  }

  static Future<void> initFlutterErrorHandling(Future<void> Function() appRunner) async {
    await init();
    await runZonedGuarded(
      () async {
        FlutterError.onError = (details) {
          AppLogger.error(
            details.exceptionAsString(),
            details.stack,
          );
        };
        PlatformDispatcher.instance.onError = (error, stack) {
          AppLogger.error(error.toString(), stack);
          return true;
        };
        await appRunner();
      },
      (error, stack) => AppLogger.error(error.toString(), stack),
    );
  }

  static void recordError(Object error, StackTrace? stack) {
    AppLogger.error(error.toString(), stack);
  }
}
