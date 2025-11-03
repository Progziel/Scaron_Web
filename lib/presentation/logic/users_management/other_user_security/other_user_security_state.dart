import '../../../../data/models/user_model/user_model.dart';    
class OtherUserSecurityState {
  final String newPassword;
  final String confirmPassword;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final bool isLoading;
  final String? errorMessage;
  final bool isPasswordValid;
  final bool isConfirmPasswordValid;
  final String? passwordErrorMessage;
    final UserModel? user;
  final bool tfaPendingValue;

  OtherUserSecurityState({
    required this.newPassword,
    required this.confirmPassword,
    required this.isPasswordVisible,
    required this.isConfirmPasswordVisible,
    required this.isLoading,
    this.errorMessage,
    required this.isPasswordValid,
    required this.isConfirmPasswordValid,
    this.passwordErrorMessage,
    this.user,
    this.tfaPendingValue = false,
  });

  factory OtherUserSecurityState.initial() {
    return OtherUserSecurityState(
      newPassword: '',
      confirmPassword: '',
      isPasswordVisible: false,
      isConfirmPasswordVisible: false,
      isLoading: false,
      errorMessage: null,
      isPasswordValid: true,
      isConfirmPasswordValid: true,
      passwordErrorMessage: null,
      user: UserModel(),
      tfaPendingValue: false,
    );
  }

  OtherUserSecurityState copyWith({
    String? newPassword,
    String? confirmPassword,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    bool? isLoading,
    String? errorMessage,
    bool? isPasswordValid,
    bool? isConfirmPasswordValid,
    String? passwordErrorMessage,
         UserModel? user,
    bool? tfaPendingValue,
  }) {
    return OtherUserSecurityState(
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible: isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isConfirmPasswordValid: isConfirmPasswordValid ?? this.isConfirmPasswordValid,
      passwordErrorMessage: passwordErrorMessage,
            user: user ?? this.user,
      tfaPendingValue: tfaPendingValue ?? this.tfaPendingValue,
    );
  }
}