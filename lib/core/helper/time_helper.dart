import 'package:intl/intl.dart';

class TimeHelper {
  static String formatTimeTo12Hour(String time24) {
    final inputFormat = DateFormat("HH:mm"); // 24-hour
    final outputFormat = DateFormat("hh:mm a"); // 12-hour with AM/PM
    final dateTime = inputFormat.parse(time24);
    return outputFormat.format(dateTime);
  }

  static String formatDateToReadable(String date) {
    final inputFormat = DateFormat("yyyy-MM-dd");
    final outputFormat = DateFormat("d MMM yyyy"); // e.g. 7 Sep 2025
    final dateTime = inputFormat.parse(date);
    return outputFormat.format(dateTime);
  }

  static String convertDateFormat(String inputDate) {
    // Example input: "Sep 7 2025"
    final inputFormat = DateFormat("dd MMM yyyy");
    final outputFormat = DateFormat("yyyy-MM-dd");

    final dateTime = inputFormat.parse(inputDate);
    return outputFormat.format(dateTime);
  }

  static String convertTo24HourFormat(String time) {
    // Example input: "02:45 PM"
    final inputFormat = RegExp(
      r'^(\d{1,2}):(\d{2})\s?(AM|PM)$',
      caseSensitive: false,
    );

    final match = inputFormat.firstMatch(time.trim());
    if (match == null) {
      throw FormatException("Invalid time format, expected 'hh:mm AM/PM'");
    }

    int hour = int.parse(match.group(1)!);
    int minute = int.parse(match.group(2)!);
    String period = match.group(3)!.toUpperCase();

    if (period == "AM") {
      if (hour == 12) hour = 0; // midnight case
    } else if (period == "PM") {
      if (hour != 12) hour += 12; // afternoon/evening case
    }

    return "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}";
  }

  static String timeAgo(DateTime dateTime) {
    final now = DateTime.now()
        .toUtc(); // Use UTC for consistency with ISO input
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return '${difference.inSeconds} second${difference.inSeconds != 1 ? 's' : ''} ago';
    }
  }
}
