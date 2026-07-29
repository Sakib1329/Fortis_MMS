import '../utils/app_logger.dart';

/// Push notification service (FCM-ready stub).
class NotificationService {
  static final NotificationService _instance = NotificationService._();
  factory NotificationService() => _instance;
  NotificationService._();

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    AppLogger.info('NotificationService initialized');
  }
}
