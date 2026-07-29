/// Animation and timeout duration constants
class DurationConstants {
  DurationConstants._();

  // Animations
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);

  // Page transitions
  static const Duration pageTransition = Duration(milliseconds: 300);

  // Splash screen
  static const Duration splashDelay = Duration(seconds: 2);

  // Snackbar
  static const Duration snackbar = Duration(seconds: 3);

  // Debounce
  static const Duration debounce = Duration(milliseconds: 400);
}
