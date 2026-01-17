import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:intl/intl.dart';

class DateHelpers {
  static String formatDate(DateTime date, {String format = 'yyyy-MM-dd'}) {
    return DateFormat(format).format(date);
  }

  static DateTime parseDate(String date, {String format = 'yyyy-MM-dd'}) {
    return DateFormat(format).parse(date);
  }

  static String formatDateICU(DateTime date, {String format = 'EEEE d/M'}) {
    return DateFormat(format).format(date);
  }

  static String formatTime(String dateString) {
    if (dateString.isEmpty || dateString.trim().isEmpty) {
      return '';
    }
    try {
      DateTime utcTime = DateTime.parse(dateString);
      DateTime localTime = utcTime.toLocal();
      return DateFormat('hh:mm a').format(localTime);
    } catch (e) {
      // Return empty string or original string if parsing fails
      return '';
    }
  }

  static String formatRelativeTime(String dateString) {
    if (dateString.isEmpty ||
        dateString.trim().isEmpty ||
        dateString == 'null') {
      return '';
    }
    try {
      DateTime utcTime = DateTime.parse(dateString);
      DateTime localTime = utcTime.toLocal();
      DateTime now = DateTime.now();
      Duration difference = now.difference(localTime);

      if (difference.isNegative || difference.inSeconds < 60) {
        return 'Just now';
      }

      int hours = difference.inHours;
      int minutes = difference.inMinutes % 60;

      if (hours == 0) {
        return '$minutes ${minutes == 1 ? "minute" : "minutes"} ago';
      } else {
        String hourStr = '$hours ${hours == 1 ? "hour" : "hours"}';
        String minuteStr = minutes > 0
            ? ' and $minutes ${minutes == 1 ? "minute" : "minutes"}'
            : '';
        return '$hourStr$minuteStr ago';
      }
    } catch (e) {
      return '';
    }
  }

  static String formatDuration(double hoursDecimal) {
    if (hoursDecimal <= 0) return '0 minutes';

    int hours = hoursDecimal.toInt();
    int minutes = ((hoursDecimal - hours) * 60).round();

    if (hours == 0) {
      return '$minutes ${minutes == 1 ? "minute" : "minutes"}';
    } else {
      String hourStr = '$hours ${hours == 1 ? "hour" : "hours"}';
      String minuteStr = minutes > 0
          ? ' and $minutes ${minutes == 1 ? "minute" : "minutes"}'
          : '';
      return '$hourStr$minuteStr';
    }
  }

  static String formatDateString(String? dateString) {
    // If null or empty, return an empty string or a default label
    if (dateString == null || dateString.isEmpty) {
      return '';
    }

    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MM-dd-yyyy').format(date);
    } catch (e) {
      // In case parsing fails (e.g., invalid format)
      return '';
    }
  }

  static Future<DateTime?> showDateDialog({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    final now = DateTime.now();
    initialDate ??= now;
    firstDate ??= DateTime(now.year - 10);
    lastDate ??= DateTime(now.year + 10);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    return pickedDate;
  }

  static Future<DateTimeRange?> showDateRange({
    required BuildContext context,
  }) async {
    final selectedDates = await showCalendarDatePicker2Dialog(
      context: context,
      dialogBackgroundColor: Colors.white,
      config: CalendarDatePicker2WithActionButtonsConfig(
        calendarType: CalendarDatePicker2Type.range,
        selectedDayHighlightColor: AppColors.primary,
        weekdayLabelTextStyle: const TextStyle(color: Colors.black),
        controlsTextStyle: const TextStyle(color: Colors.black),
        dayTextStyle: const TextStyle(color: Colors.black),
      ),
      dialogSize: const Size(325, 400),
      borderRadius: BorderRadius.circular(15),
    );

    if (selectedDates != null && selectedDates.length == 2) {
      return DateTimeRange(
          start: selectedDates.first!, end: selectedDates.last!);
    }

    return null;
  }

  static String formatMessageDate(DateTime? date) {
    final sendTime =
        DateTime.parse(date?.toString() ?? DateTime.now().toString());
    final formattedTime = DateFormat('hh:mm').format(sendTime);
    return formattedTime;
  }

  static String formatDateRange(DateTime? startDate, DateTime? endDate) {
    if (startDate == null || endDate == null) {
      return "Select Date Range";
    }

    final formatter = DateFormat('MMM dd');
    final start = formatter.format(startDate);
    final end = formatter.format(endDate);

    return "$start - $end";
  }

// incoming date format: 2025-02-08 -> output: 2nd Feb
  static String formatStringDate(String date) {
    if (date.isEmpty) return '';
    DateTime parsedDate = DateTime.parse(date);
    String dayWithSuffix = _addOrdinalSuffix(parsedDate.day);
    String month = _getMonthAbbreviation(parsedDate.month);
    return '$dayWithSuffix $month';
  }

  static String _addOrdinalSuffix(int day) {
    if (day >= 11 && day <= 13) {
      return '${day}th';
    }
    switch (day % 10) {
      case 1:
        return '${day}st';
      case 2:
        return '${day}nd';
      case 3:
        return '${day}rd';
      default:
        return '${day}th';
    }
  }

  static String _getMonthAbbreviation(int month) {
    const monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return monthNames[month - 1];
  }
}
