import 'package:flutter/services.dart';

class CommonUtil {
  static List<TextInputFormatter> get decimalNumberFormatter {
    return [
      FilteringTextInputFormatter.allow(
        RegExp(r'^(?!0\d)\d*\.?\d{0,}$'),
      ),
    ];
  }

static List<TextInputFormatter> get phoneFormatter {
    return [
      FilteringTextInputFormatter.allow(RegExp(r'^\+?\d*$')),
    ];
  }
  
}
