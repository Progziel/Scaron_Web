class ForgotPassState {
  final String email;

  final bool isFormValid;
  final bool isLoading;
  final bool showErrors;

  ForgotPassState({
    required this.email,
    required this.isFormValid,
    required this.isLoading,
    required this.showErrors,
  });

  factory ForgotPassState.initial() {
    return ForgotPassState(
      email: '',
      isFormValid: false,
      isLoading: false,
      showErrors: false,
    );
  }
  ForgotPassState copyWith({
    String? email,
    bool? isFormValid,
    bool? isLoading,
    bool? showErrors,
  }) {
    return ForgotPassState(
      email: email ?? this.email,
      isFormValid: isFormValid ?? this.isFormValid,
      isLoading: isLoading ?? this.isLoading,
      showErrors: showErrors ?? this.showErrors,
    );
  }
}
