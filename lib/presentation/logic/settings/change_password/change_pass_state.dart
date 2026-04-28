class ChangePasswordState {
  final String newPassword;
  final String confirmPassword;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final bool isLoading;
  final String? errorMessage;
  final bool isPasswordValid;
  final bool isConfirmPasswordValid;
  final String? passwordErrorMessage;

  ChangePasswordState({
    required this.newPassword,
    required this.confirmPassword,
    required this.isPasswordVisible,
    required this.isConfirmPasswordVisible,
    required this.isLoading,
    this.errorMessage,
    required this.isPasswordValid,
    required this.isConfirmPasswordValid,
    this.passwordErrorMessage,
  });

  factory ChangePasswordState.initial() {
    return ChangePasswordState(
      newPassword: '',
      confirmPassword: '',
      isPasswordVisible: false,
      isConfirmPasswordVisible: false,
      isLoading: false,
      errorMessage: null,
      isPasswordValid: true,
      isConfirmPasswordValid: true,
      passwordErrorMessage: null,
    );
  }

  ChangePasswordState copyWith({
    String? newPassword,
    String? confirmPassword,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    bool? isLoading,
    String? errorMessage,
    bool? isPasswordValid,
    bool? isConfirmPasswordValid,
    String? passwordErrorMessage,
  }) {
    return ChangePasswordState(
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible:
          isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isConfirmPasswordValid:
          isConfirmPasswordValid ?? this.isConfirmPasswordValid,
      passwordErrorMessage: passwordErrorMessage ?? this.passwordErrorMessage,
    );
  }
}
