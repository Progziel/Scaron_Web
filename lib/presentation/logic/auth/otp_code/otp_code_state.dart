class OtpState {
  final String otpCode;
  final bool isOtpValid;
  final bool resendAvailable;
  final int timerSeconds;
  final bool isLoading;

  OtpState({
    this.otpCode = '',
    this.isOtpValid = false,
    this.resendAvailable = true,
    this.timerSeconds = 0,
    this.isLoading = false,
  });

  factory OtpState.initial() => OtpState();

  OtpState copyWith({
    String? otpCode,
    bool? isOtpValid,
    bool? resendAvailable,
    int? timerSeconds,
    bool? isLoading,
  }) {
    return OtpState(
      otpCode: otpCode ?? this.otpCode,
      isOtpValid: isOtpValid ?? this.isOtpValid,
      resendAvailable: resendAvailable ?? this.resendAvailable,
      timerSeconds: timerSeconds ?? this.timerSeconds,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
