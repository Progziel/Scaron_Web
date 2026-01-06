import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show Cubit;
import '../../../../core/utils/utils.dart';
import '../../../../core/utils/validation_util.dart';
import '../../../../data/repositories/auth_repository/auth_repository.dart';
import '../../../../initializer.dart';
import '../../../../navigation/app_navigation.dart';
import '../../../../navigation/route_name.dart';
import 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final authRepository = sl<AuthRepository>();

  ResetPasswordCubit() : super(ResetPasswordState.initial());

  void updateNewPassword(String password) {
    final validationResult = Validators.validate(password);
    emit(state.copyWith(
      newPassword: password,
      isPasswordValid: validationResult.isValid,
      isConfirmPasswordValid:
          _validateConfirmPassword(password, state.confirmPassword),
      passwordErrorMessage: validationResult.errorMessage,
    ));
  }

  void updateConfirmPassword(String confirmPassword) {
    final isValid =
        _validateConfirmPassword(state.newPassword, confirmPassword);
    emit(state.copyWith(
      confirmPassword: confirmPassword,
      isConfirmPasswordValid: isValid,
    ));
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  void toggleConfirmPasswordVisibility() {
    emit(state.copyWith(
        isConfirmPasswordVisible: !state.isConfirmPasswordVisible));
  }

  bool _validateConfirmPassword(String password, String confirmPassword) {
    return password == confirmPassword && confirmPassword.isNotEmpty;
  }

  Future<void> resetPassword(BuildContext context) async {
    if (!state.isPasswordValid || !state.isConfirmPasswordValid) {
      showCustomSnackbar(
        context: context,
        message: state.isPasswordValid
            ? StringKeys.passwordDontMatch
            : state.passwordErrorMessage ?? 'Invalid password format',
        type: SnackbarType.error,
      );
      return;
    }

    emit(state.copyWith(isLoading: true));

    final response = await authRepository.resetPassword(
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
        showCustomSnackbar(
          context: context,
          message: StringKeys.resetPasswordSuccess,
          type: SnackbarType.success,
        );
        AppNavigation.popUntil(RouteName.dashboard);
      },
    );
  }
}
