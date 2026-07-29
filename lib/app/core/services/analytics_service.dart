import '../utils/app_logger.dart';

/// Analytics wrapper (Firebase-ready stub).
class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._();
  factory AnalyticsService() => _instance;
  AnalyticsService._();

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    AppLogger.info('AnalyticsService initialized');
  }

  static void track(String event, [Map<String, Object?>? params]) {
    AppLogger.debug('Analytics: $event ${params ?? {}}');
  }
}
