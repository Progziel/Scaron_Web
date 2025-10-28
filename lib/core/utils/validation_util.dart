class Validators {
  static bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }

  static bool isValidPassword(String password) => password.length >= 6;
  static bool isNotEmpty(String value) => value.trim().isNotEmpty;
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

    // const uppercasePattern = r'(?=.*[A-Z])';
    // if (!RegExp(uppercasePattern).hasMatch(password)) {
    //   return PasswordValidationResult(
    //     isValid: false,
    //     errorMessage: 'Password must contain at least one uppercase letter',
    //   );
    // }

    // const lowercasePattern = r'(?=.*[a-z])';
    // if (!RegExp(lowercasePattern).hasMatch(password)) {
    //   return PasswordValidationResult(
    //     isValid: false,
    //     errorMessage: 'Password must contain at least one lowercase letter',
    //   );
    // }

    // const numberPattern = r'(?=.*\d)';
    // if (!RegExp(numberPattern).hasMatch(password)) {
    //   return PasswordValidationResult(
    //     isValid: false,
    //     errorMessage: 'Password must contain at least one number',
    //   );
    // }

    // const specialCharPattern = r'(?=.*[@$!%*?&])';
    // if (!RegExp(specialCharPattern).hasMatch(password)) {
    //   return PasswordValidationResult(
    //     isValid: false,
    //     errorMessage: 'Password must contain at least one special character (@\$!%*?&)',
    //   );
    // }

    return PasswordValidationResult(isValid: true, errorMessage: null);
  }
}
class PasswordValidationResult {
  final bool isValid;
  final String? errorMessage;

  PasswordValidationResult({required this.isValid, this.errorMessage});
}