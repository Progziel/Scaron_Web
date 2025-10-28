class LoginState {
  final bool isPasswordVisible;
  final bool isLoading;

  LoginState({
    required this.isPasswordVisible,
    required this.isLoading,
  });

  factory LoginState.initial() {
    return LoginState(
      isPasswordVisible: false,
      isLoading: false,
    );
  }
  LoginState copyWith({
    bool? isPasswordVisible,
    bool? isLoading,
  }) {
    return LoginState(
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
