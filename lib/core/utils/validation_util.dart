class Validators {
  static bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }

  static bool isValidPassword(String password) => password.length >= 6;
  static bool isValidEmptyPassword(String password) => password.isNotEmpty;
  static bool isNotEmpty(String value) => value.trim().isNotEmpty;
  static bool isValidPhone(String phone) {
    final trimmed = phone.replaceAll(RegExp(r'\s'), '');
    return trimmed.length >= 10;
  }
  // static double calculatePasswordStrength(String password) {
  //   double strength = 0;

  //   if (password.length >= 6) strength += 0.25;
  //   if (RegExp(r'[A-Z]').hasMatch(password)) strength += 0.25;
  //   if (RegExp(r'[0-9]').hasMatch(password)) strength += 0.25;
  //   if (RegExp(r'[!@#\$&*~]').hasMatch(password)) strength += 0.25;

  //   return strength.clamp(0.0, 1.0);
  // }

  static bool isValidOtp(String code) {
    final regex = RegExp(r'^\d{5}$');
    return regex.hasMatch(code);
  }

  static bool isValidNumber(String value) {
    if (value.trim().isEmpty) return false;
    final parsed = double.tryParse(value.trim());
    return parsed != null && parsed > 0;
  }

//password
  static PasswordValidationResult validate(String password) {
    if (password.isEmpty) {
      return PasswordValidationResult(
        isValid: false,
        errorMessage: 'Password cannot be empty',
      );
    }

    if (password.length < 8) {
      return PasswordValidationResult(
        isValid: false,
        errorMessage: 'Password must be at least 8 characters',
      );
    }

    return PasswordValidationResult(isValid: true, errorMessage: null);
  }
}

class PasswordValidationResult {
  final bool isValid;
  final String? errorMessage;

  PasswordValidationResult({required this.isValid, this.errorMessage});
}

/// utils/phone_validator.dart
class PhoneValidator {
  static const int maxLength = 16;
  static final RegExp _phoneRegExp = RegExp(r'^\+?\d{1,15}$');

  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a phone number';
    }

    final trimmed = value.replaceAll(RegExp(r'\s'), '');

    if (trimmed.length > maxLength) {
      return 'Phone number is too long (max $maxLength characters)';
    }

    if (!_phoneRegExp.hasMatch(trimmed)) {
      return 'Enter a valid phone number (e.g. +1234567890)';
    }

    return null;
  }
}
