import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/base/base_controller.dart';
import '../../../core/services/auth_service.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../routes/app_routes.dart';

class SettingsController extends BaseController {
  final appVersion = '1.0.0'.obs;

  UserEntity? get currentUser => AuthService.to.currentUser;

  @override
  void onInit() {
    super.onInit();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    await runAsync(() async {
      final info = await PackageInfo.fromPlatform();
      appVersion.value = info.version;
    }, showLoading: false);
  }

  void openAccountInformation() => Get.toNamed(AppRoutes.accountInformation);

  void openPrivacyPolicy() => Get.toNamed(AppRoutes.privacyPolicy);

  void openTermsConditions() => Get.toNamed(AppRoutes.termsConditions);

  void showDeleteAccountDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.delete_forever_rounded, color: Colors.red, size: 22),
            ),
            const SizedBox(width: 12),
            const Text('Delete Account'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'This is an in-house application managed by the Fortis Garments IT team.',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            const Text(
              'Accounts are created and managed exclusively by administrators. '
              'You cannot delete your own account from the app.\n\n'
              'To request account deletion, please contact our IT support:',
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                Clipboard.setData(
                  const ClipboardData(text: 'it@fortisgarments.com'),
                );
                Get.back();
                Get.snackbar(
                  'Copied!',
                  'it@fortisgarments.com copied to clipboard',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green.withValues(alpha: 0.9),
                  colorText: Colors.white,
                  icon: const Icon(Icons.check_circle_rounded, color: Colors.white),
                  margin: const EdgeInsets.all(12),
                  borderRadius: 12,
                  duration: const Duration(seconds: 2),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue.withValues(alpha: 0.25)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.email_outlined, size: 16, color: Colors.blue),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'it@fortisgarments.com',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.copy_rounded, size: 14, color: Colors.blue),
                  ],
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void toggleDarkMode(bool isDark) {
    Get.changeThemeMode(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> logout() async {
    await runAsync(() async {
      await AuthService.to.logout();
      Get.offAllNamed(AppRoutes.login);
    }, showLoading: true);
  }
}
