import 'package:get/get.dart';

import '../network/api_client.dart';
import '../network/network_info.dart';
import '../services/analytics_service.dart';
import '../services/auth_service.dart';
import '../services/connectivity_service.dart';
import '../services/crashlytics_service.dart';
import '../services/notification_service.dart';
import '../storage/secure_storage.dart';
import '../storage/storage_service.dart';

class InjectionContainer {
  /// Phase 1: Must complete before first frame (<100ms target).
  static Future<void> initCritical() async {
    Get.put<SecureStorage>(SecureStorage(), permanent: true);
    Get.put<StorageService>(StorageService.instance, permanent: true);
    Get.put<ApiClient>(ApiClient.instance, permanent: true);
    Get.put<NetworkInfo>(NetworkInfo(), permanent: true);

    await Get.putAsync<AuthService>(
      () async => AuthService().init(),
      permanent: true,
    );
  }

  /// Phase 2: Deferred after first frame (FCM, analytics, connectivity).
  static Future<void> initDeferred() async {
    if (!Get.isRegistered<ConnectivityService>()) {
      Get.put<ConnectivityService>(ConnectivityService(), permanent: true);
    }
    await NotificationService().init();
    await CrashlyticsService.init();
    await AnalyticsService().init();
  }

  /// Boilerplate-compatible alias.
  static Future<void> init() async {
    await initCritical();
    await initDeferred();
  }
}
