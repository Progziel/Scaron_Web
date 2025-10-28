class TwoFacCodeState {
  final String otpCode;
  final bool isOtpValid;
  final bool resendAvailable;
  final int timerSeconds;
  final bool isLoading;

  TwoFacCodeState({
    this.otpCode = '',
    this.isOtpValid = false,
    this.resendAvailable = true,
    this.timerSeconds = 0,
    this.isLoading = false,
  });

  factory TwoFacCodeState.initial() => TwoFacCodeState();

  TwoFacCodeState copyWith({
    String? otpCode,
    bool? isOtpValid,
    bool? resendAvailable,
    int? timerSeconds,
    bool? isLoading,
  }) {
    return TwoFacCodeState(
      otpCode: otpCode ?? this.otpCode,
      isOtpValid: isOtpValid ?? this.isOtpValid,
      resendAvailable: resendAvailable ?? this.resendAvailable,
      timerSeconds: timerSeconds ?? this.timerSeconds,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
