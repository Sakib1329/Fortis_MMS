/// String utility helpers.
class StringUtils {
  StringUtils._();

  /// Capitalize first letter: "hello" → "Hello"
  static String capitalize(String value) {
    if (value.isEmpty) return value;
    return '${value[0].toUpperCase()}${value.substring(1)}';
  }

  /// Title case: "hello world" → "Hello World"
  static String titleCase(String value) {
    return value
        .split(' ')
        .map((w) => w.isEmpty ? w : capitalize(w))
        .join(' ');
  }

  /// Truncate with ellipsis: "Hello World" → "Hello..."
  static String truncate(String value, int maxLength) {
    if (value.length <= maxLength) return value;
    return '${value.substring(0, maxLength)}...';
  }

  /// Extract initials: "John Doe" → "JD"
  static String initials(String name, {int count = 2}) {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts
        .take(count)
        .map((p) => p.isNotEmpty ? p[0].toUpperCase() : '')
        .join();
  }

  /// Check if string is null or empty
  static bool isNullOrEmpty(String? value) =>
      value == null || value.trim().isEmpty;
}
