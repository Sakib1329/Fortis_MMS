import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_spacing.dart';
import 'app_button.dart';

/// Confirm/alert/custom dialog helpers.
class AppDialog {
  AppDialog._();

  /// Show a confirmation dialog
  static Future<bool> confirm({
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    bool isDanger = false,
  }) async {
    final result = await Get.dialog<bool>(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppSpacing.radiusXl,
          ),
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text(cancelLabel),
          ),
          AppButton(
            label: confirmLabel,
            variant: isDanger
                ? AppButtonVariant.danger
                : AppButtonVariant.primary,
            size: AppButtonSize.sm,
            onPressed: () => Get.back(result: true),
          ),
        ],
      ),
      barrierDismissible: false,
    );
    return result ?? false;
  }

  /// Show a simple alert
  static Future<void> alert({
    required String title,
    required String message,
    String buttonLabel = 'OK',
  }) async {
    await Get.dialog<void>(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppSpacing.radiusXl,
          ),
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          AppButton(
            label: buttonLabel,
            size: AppButtonSize.sm,
            onPressed: () => Get.back(),
          ),
        ],
      ),
    );
  }
}
