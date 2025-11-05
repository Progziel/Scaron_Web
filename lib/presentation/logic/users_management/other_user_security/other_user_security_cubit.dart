
import '../../../../data/repositories/user_repository/other_user_repository.dart';
import 'other_user_security_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/models/user_model/other_user_model.dart';
import '../../../../core/utils/validation_util.dart';
import '../../../../core/utils/utils.dart';
import '../../../../initializer.dart';
import '../../../../core/translation/string_keys.dart'; 

class OtherUserSecurityCubit extends Cubit<OtherUserSecurityState> {

  final  otherUserRepository = sl<OtherUserRepository>();
   final String  userId;
  OtherUserSecurityCubit({required this.userId})
      : super(OtherUserSecurityState.initial()) {
    // Initialize by fetching user data
    init();
  }  


final passwordController = TextEditingController();
final confirmPasswordController = TextEditingController();

  /// Initialize and fetch user data
  Future<void> init() async {
    await fetchUserData();
  }

  /// Fetch user data to get current TFA status
  Future<void> fetchUserData() async {
    emit(state.copyWith(isLoading2: true));
    
    final response = await otherUserRepository.getOtherUserById(userId: userId);
    
    response.fold(
      (error) {
        emit(state.copyWith(
          isLoading2: false,
          errorMessage: error,
        ));
      },
      (user) {
        emit(state.copyWith(
          isLoading2: false,
          user: user,
          tfaPendingValue: user.tfaEnabled ?? false,
          errorMessage: null,
        ));
      },
    );
  }

  void updateNewPassword(String password) {
    final validationResult = Validators.validate(password);
    emit(state.copyWith(
      newPassword: password,
      isPasswordValid: validationResult.isValid,
      isConfirmPasswordValid: _validateConfirmPassword(password, state.confirmPassword),
      passwordErrorMessage: validationResult.errorMessage,
    ));
  }

  void updateConfirmPassword(String confirmPassword) {
    final isValid = _validateConfirmPassword(state.newPassword, confirmPassword);
    emit(state.copyWith(
      confirmPassword: confirmPassword,
      isConfirmPasswordValid: isValid,
    ));
  }
  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  void toggleConfirmPasswordVisibility() {
    emit(state.copyWith(isConfirmPasswordVisible: !state.isConfirmPasswordVisible));
  }

  bool _validateConfirmPassword(String password, String confirmPassword) {
    return password == confirmPassword && confirmPassword.isNotEmpty;
  }

  Future<void> changePassword(BuildContext context) async {
    if (!state.isPasswordValid || !state.isConfirmPasswordValid) {
      showCustomSnackbar(
        context: context,
        message: state.isPasswordValid
            ? 'Passwords do not match'
            : state.passwordErrorMessage ?? 'Invalid password format',
        type: SnackbarType.error,
      );
      return;
    }

    emit(state.copyWith(isLoading: true));

    final response = await otherUserRepository.otherUserChangePassword(
      userId: userId,
      newPassword: state.newPassword,
    );

    response.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
        showCustomSnackbar(
          context: context,
          message: error,
          type: SnackbarType.error,
        );
      },
      (success) {
        emit(state.copyWith(isLoading: false));
        passwordController.clear();
        confirmPasswordController.clear();
        showCustomSnackbar(
          context: context,
          message: StringKeys.passwordChangedSuccess,
          type: SnackbarType.success,
        );
      },
    );
  }
 
   void toggleTFA(BuildContext context, bool value) async {
    // Store the previous value in case we need to revert
    final previousValue = state.user?.tfaEnabled ?? false;
    
    // Optimistically update the UI
    emit(state.copyWith(isLoading2: true, tfaPendingValue: value));
    
    final userModel = OtherUserModel(
      id: userId,
      tfaEnabled: value,
    );
    
    final response = await otherUserRepository.otherUserUpdate(updateModel: userModel);
    
    response.fold(
      (error) {
        // Revert the toggle on error
        emit(state.copyWith(
          isLoading2: false,
          errorMessage: error,
          tfaPendingValue: previousValue,
        ));
        showCustomSnackbar(
          context: context,
          message: error,
          type: SnackbarType.error,
        );
      },
      (updatedUser) {
        // Update state with the new user data
        emit(state.copyWith(
          isLoading2: false,
          user: updatedUser,
          tfaPendingValue: updatedUser.tfaEnabled ?? false,
          errorMessage: null,
        ));
        showCustomSnackbar(
          context: context,
          message: value ? 'TFA Enabled' : 'TFA Disabled',
          type: SnackbarType.success,
        );
      },
    );
  }
}