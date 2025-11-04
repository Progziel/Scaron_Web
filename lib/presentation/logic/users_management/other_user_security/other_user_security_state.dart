import '../../../../data/models/user_model/other_user_model.dart';
import '../../../../data/models/user_model/user_model.dart';    
class OtherUserSecurityState {
  final String newPassword;
  final String confirmPassword;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final bool isLoading;
  final bool isLoading2;
  final String? errorMessage;
  final bool isPasswordValid;
  final bool isConfirmPasswordValid;
  final String? passwordErrorMessage;
    final OtherUserModel? user;
  final bool tfaPendingValue;

  OtherUserSecurityState({
    required this.newPassword,
    required this.confirmPassword,
    required this.isPasswordVisible,
    required this.isConfirmPasswordVisible,
    required this.isLoading,
    required this.isLoading2,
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
      isLoading2: false,
      errorMessage: null,
      isPasswordValid: true,
      isConfirmPasswordValid: true,
      passwordErrorMessage: null,
      user: OtherUserModel(),
      tfaPendingValue: false,
    );
  }

  OtherUserSecurityState copyWith({
    String? newPassword,
    String? confirmPassword,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    bool? isLoading,
    bool? isLoading2,
    String? errorMessage,
    bool? isPasswordValid,
    bool? isConfirmPasswordValid,
    String? passwordErrorMessage,
    OtherUserModel? user,
    bool? tfaPendingValue,
  }) {
    return OtherUserSecurityState(
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible: isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      isLoading: isLoading ?? this.isLoading,
      isLoading2: isLoading2 ?? this.isLoading2,
      errorMessage: errorMessage,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isConfirmPasswordValid: isConfirmPasswordValid ?? this.isConfirmPasswordValid,
      passwordErrorMessage: passwordErrorMessage,
       user: user ?? this.user,
      tfaPendingValue: tfaPendingValue ?? this.tfaPendingValue,
    );
  }
}