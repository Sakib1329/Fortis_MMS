import 'package:flutter/material.dart';

/// Extensions on [String] for common operations.
extension StringExtensions on String {
  /// Capitalize first letter
  String get capitalized =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  /// Title case
  String get titleCased =>
      split(' ').map((w) => w.capitalized).join(' ');

  /// Check if valid email
  bool get isValidEmail => RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      ).hasMatch(this);

  /// Check if valid phone
  bool get isValidPhone =>
      RegExp(r'^\+?[0-9]{7,15}$').hasMatch(replaceAll(' ', ''));

  /// Convert to Color from hex string (e.g. "#FF5733")
  Color? get toColor {
    try {
      final hex = replaceFirst('#', '');
      final value = int.parse(
        hex.length == 6 ? 'FF$hex' : hex,
        radix: 16,
      );
      return Color(value);
    } catch (_) {
      return null;
    }
  }
}
