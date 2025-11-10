class LoginState {
  final bool isPasswordVisible;
  final bool isLoading;
  final bool isRemember;

  LoginState({
    required this.isPasswordVisible,
    required this.isLoading,
    required this.isRemember,
  });

  factory LoginState.initial() {
    return LoginState(
      isPasswordVisible: false,
      isLoading: false,
      isRemember: false,
    );
  }
  LoginState copyWith({
    bool? isPasswordVisible,
    bool? isLoading,
    bool? isRemember,
  }) {
    return LoginState(
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isLoading: isLoading ?? this.isLoading,
      isRemember: isRemember ?? this.isRemember,
    );
  }
}
