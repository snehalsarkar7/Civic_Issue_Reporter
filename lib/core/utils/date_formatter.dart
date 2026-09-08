import 'package:intl/intl.dart';

/// Formatting utilities for dates and timestamps.
class DateFormatter {
  DateFormatter._();

  static final DateFormat _fullFormat = DateFormat('d MMM yyyy, h:mm a');
  static final DateFormat _shortFormat = DateFormat('d MMM yyyy');
  static final DateFormat _timeFormat = DateFormat('h:mm a');

  /// Full readable date/time (e.g., "8 Sep 2026, 10:42 PM")
  static String formatFull(DateTime dateTime) {
    return _fullFormat.format(dateTime);
  }

  /// Short date (e.g., "8 Sep 2026")
  static String formatShort(DateTime dateTime) {
    return _shortFormat.format(dateTime);
  }

  /// Time only (e.g., "10:42 PM")
  static String formatTime(DateTime dateTime) {
    return _timeFormat.format(dateTime);
  }

  /// Relative human-readable time (e.g. "Just now", "15m ago", "2h ago", "Yesterday", "3d ago")
  static String formatRelative(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.isNegative || difference.inSeconds < 45) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return _shortFormat.format(dateTime);
    }
  }
}
