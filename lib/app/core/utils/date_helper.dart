import 'package:intl/intl.dart';

/// Date formatting and parsing helpers.
class DateHelper {
  DateHelper._();

  static final _dayMonthYear = DateFormat('dd MMM yyyy');
  static final _dayMonthYearTime = DateFormat('dd MMM yyyy, hh:mm a');
  static final _timeOnly = DateFormat('hh:mm a');
  static final _iso = DateFormat('yyyy-MM-dd');
  static final _monthYear = DateFormat('MMMM yyyy');

  /// "25 Dec 2025"
  static String formatDate(DateTime date) =>
      _dayMonthYear.format(date);

  /// "25 Dec 2025, 03:30 PM"
  static String formatDateTime(DateTime date) =>
      _dayMonthYearTime.format(date);

  /// "03:30 PM"
  static String formatTime(DateTime date) =>
      _timeOnly.format(date);

  /// "2025-12-25"
  static String toIso(DateTime date) => _iso.format(date);

  /// "December 2025"
  static String formatMonthYear(DateTime date) =>
      _monthYear.format(date);

  /// Parse ISO string safely
  static DateTime? tryParse(String? value) {
    if (value == null || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }

  /// "2 hours ago", "Just now", etc.
  static String timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return formatDate(date);
  }
}
