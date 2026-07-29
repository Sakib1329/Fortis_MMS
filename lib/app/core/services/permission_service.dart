import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import '../utils/app_logger.dart';

/// Centralized runtime permission handling.
class PermissionService extends GetxService {
  static PermissionService get to => Get.find();

  /// Request a single permission, returns true if granted
  Future<bool> request(Permission permission) async {
    final status = await permission.request();
    AppLogger.info(
      'Permission ${permission.toString()}: $status',
    );
    return status.isGranted;
  }

  /// Check if a permission is already granted
  Future<bool> isGranted(Permission permission) async {
    return permission.isGranted;
  }

  /// Request camera permission
  Future<bool> requestCamera() => request(Permission.camera);

  /// Request photo library permission
  Future<bool> requestPhotos() => request(Permission.photos);

  /// Request location permission
  Future<bool> requestLocation() =>
      request(Permission.locationWhenInUse);

  /// Request notification permission
  Future<bool> requestNotification() =>
      request(Permission.notification);

  /// Open app settings if permission permanently denied
  Future<void> openSettings() => openAppSettings();
}
