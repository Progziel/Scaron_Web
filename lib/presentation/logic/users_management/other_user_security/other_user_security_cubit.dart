
import '../../../../data/repositories/user_repository/other_user_repository.dart';
import 'other_user_security_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/models/user_model/other_user_model.dart';
import '../../../../core/utils/validation_util.dart';
import '../../../../core/utils/utils.dart';
import '../../../../initializer.dart';
import '../../../../core/translation/string_keys.dart'; 
import '../../../../data/models/user_model/user_model.dart';

class OtherUserSecurityCubit extends Cubit<OtherUserSecurityState> {

  final  otherUserRepository = sl<OtherUserRepository>();
   final String  userId;
  OtherUserSecurityCubit({required this.userId})
      : super(OtherUserSecurityState.initial());  


final passwordController = TextEditingController();
final confirmPasswordController = TextEditingController();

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
    emit(state.copyWith(isLoading2: true));
    final userModel = OtherUserModel(
      id: userId,
      tfaEnabled: value,
    
    );
    try {
      await otherUserRepository.otherUserUpdate( updateModel: userModel);
      emit(state.copyWith(isLoading2: false));
    } catch (e) {
      emit(state.copyWith(isLoading2: false, errorMessage: 'Failed to update TFA: $e'));
    }
  }
}