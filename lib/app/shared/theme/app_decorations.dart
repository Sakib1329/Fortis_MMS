import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_spacing.dart';

/// Predefined BoxDecoration presets for cards, containers, etc.
class AppDecorations {
  AppDecorations._();

  /// Standard card decoration
  static BoxDecoration get card => BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.grey200),
      );

  /// Elevated card with shadow
  static BoxDecoration get cardElevated => BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );

  /// Input field container
  static BoxDecoration get inputField => BoxDecoration(
        color: AppColors.grey50,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.grey200),
      );

  /// Bottom sheet decoration
  static BoxDecoration get bottomSheet => const BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      );

  /// Rounded container with primary accent
  static BoxDecoration get primaryAccent => BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      );

  /// Circular avatar placeholder
  static BoxDecoration get avatarPlaceholder => const BoxDecoration(
        color: AppColors.grey200,
        shape: BoxShape.circle,
      );
}
