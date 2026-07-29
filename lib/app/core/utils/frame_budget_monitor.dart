import 'dart:developer' as developer;
import 'package:flutter/scheduler.dart';
import '../../config/app_config.dart';

class FrameBudgetMonitor {
  static void start() {
    if (!AppConfig.instance.isDevelopment) return;
    SchedulerBinding.instance.addTimingsCallback(_onTimings);
  }

  static void stop() {
    SchedulerBinding.instance.removeTimingsCallback(_onTimings);
  }

  static void _onTimings(List<FrameTiming> timings) {
    for (final timing in timings) {
      final buildMs =
          timing.buildDuration.inMicroseconds / 1000.0;
      final rasterMs =
          timing.rasterDuration.inMicroseconds / 1000.0;
      final totalMs = buildMs + rasterMs;

      if (totalMs > 16) {
        developer.log(
          '⚠️ JANK DETECTED: ${totalMs.toStringAsFixed(1)}ms '
          '(build: ${buildMs.toStringAsFixed(1)}ms, '
          'raster: ${rasterMs.toStringAsFixed(1)}ms)',
          name: 'FrameBudget',
          level: 900,
        );
      }
    }
  }
}
