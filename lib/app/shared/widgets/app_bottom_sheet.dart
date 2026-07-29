import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_spacing.dart';

/// Styled bottom sheet helpers.
class AppBottomSheet {
  AppBottomSheet._();

  /// Show a standard bottom sheet
  static Future<T?> show<T>({
    required Widget child,
    bool isDismissible = true,
    bool enableDrag = true,
    bool isScrollControlled = true,
  }) {
    return Get.bottomSheet<T>(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.base),
                child: child,
              ),
            ),
          ],
        ),
      ),
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: isScrollControlled,
    );
  }

  /// Show a bottom sheet with a title
  static Future<T?> showWithTitle<T>({
    required String title,
    required Widget child,
    bool isDismissible = true,
  }) {
    return show<T>(
      isDismissible: isDismissible,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.sm),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.base),
          Flexible(child: child),
        ],
      ),
    );
  }
}
