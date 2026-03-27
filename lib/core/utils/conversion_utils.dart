import 'dart:convert';
import 'package:intl/intl.dart';

class ConversionUtils {
  static double toDouble(String value) {
    return double.tryParse(value.trim()) ?? 0.0;
  }

  static int toInt(String value) {
    return int.tryParse(value.trim()) ?? 0;
  }

  static String sanitizeString(String? value) {
    return value?.trim() ?? '';
  }

  static String enumToString<T>(T enumValue) {
    return enumValue.toString().split('.').last;
  }

  String toRawJsonString(String json) {
    final dynamic decoded = jsonDecode(json);
    return jsonEncode(decoded);
  }

  static String formatDecimalPattern(int number) {
    final formatter = NumberFormat.decimalPattern();
    return formatter.format(number);
  }

  static String formatCompactNumber(num number) {
    if (number < 1000000) {
      // Format full number with 2 decimals, no comma
      return number.toStringAsFixed(2);
    }

    if (number >= 1000000 && number < 1000000000) {
      double value = number / 1000000;
      return '${value.toStringAsFixed(2)}M';
    }

    if (number >= 1000000000) {
      double value = number / 1000000000;
      return '${value.toStringAsFixed(2)}B';
    }

    // Fallback
    return number.toStringAsFixed(2);
  }

  static String formatPower(num? value) {
    if (value == null) return "-";   

    if (value >= 1e9) {
      return "${(value / 1e9).toStringAsFixed(2)} GW";
    } else if (value >= 1e6) {
      return "${(value / 1e6).toStringAsFixed(2)} MW";
    } else if (value >= 1e3) {
      return "${(value / 1e3).toStringAsFixed(2)} kW";
    } else {
      // For values less than 1000, assume they are already in kW and show as kW
      return "${value.toStringAsFixed(2)} kW";
    }
  }

  String formatReportValue(double? value) {
    if (value == null || value == 0) return '-';
    return value.toStringAsFixed(2);
  }
}
