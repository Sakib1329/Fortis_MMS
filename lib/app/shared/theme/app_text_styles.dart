import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Predefined TextStyle definitions.
class AppTextStyles {
  AppTextStyles._();

  // ── Headings ──
  static const h1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );

  static const h2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );

  static const h3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static const h4 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  // ── Body ──
  static const bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  // ── Labels ──
  static const labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  static const labelSmall = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  // ── Caption ──
  static const caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.grey500,
  );

  // ── Button ──
  static const button = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  // ── Compatibility (from lib2) ──
  static const bold = TextStyle(fontWeight: FontWeight.w700);
  static const semiBold = TextStyle(fontWeight: FontWeight.w600);
  static const medium = TextStyle(fontWeight: FontWeight.w500);
  static const regular = TextStyle(fontWeight: FontWeight.w400);
}
