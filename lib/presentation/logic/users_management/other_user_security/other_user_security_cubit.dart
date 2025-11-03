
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
   void toggleTFA( context, bool value) async {
    emit(state.copyWith( isLoading: true));
      final otherUserModel = OtherUserModel(
      id: userId,

      tfaEnabled: value,
    );
    try {
     await otherUserRepository.otherUserUpdate(updateModel: otherUserModel);
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: 'Fapiled to update TFA: $e'));
      showCustomSnackbar(
        context: context,
        message: 'Failed to update TFA: $e',
        type: SnackbarType.error,
      );
    }
  }
  void setTfaPendingValue(bool value) {
    emit(state.copyWith(tfaPendingValue: value));
  }
  Future<void> updateSecuritySettings(BuildContext context) async {
    emit(state.copyWith(isLoading: true));
    final otherUserModel = OtherUserModel(
      id: userId,
      tfaEnabled: state.tfaPendingValue,
    );
    bool tfaUpdated = false;
    bool passwordUpdated = false;
    String? error;
    try {
      if (state.user?.TFA_enabled != state.tfaPendingValue) {
        final updateResult = await otherUserRepository.otherUserUpdate(updateModel: otherUserModel);
        tfaUpdated = updateResult.isRight();
        error = updateResult.fold((l) => l, (r) => null);
      }
      // Password: Only change if a new password is provided
      if (state.newPassword.isNotEmpty && state.isPasswordValid && state.isConfirmPasswordValid) {
        final pwResult = await otherUserRepository.otherUserChangePassword(userId: userId, newPassword: state.newPassword);
        passwordUpdated = pwResult.isRight();
        if (!passwordUpdated) error = pwResult.fold((l) => l, (r) => null);
      }
      // Refetch user for up-to-date values
      final refetchResult = await otherUserRepository.getOtherUserById(userId: userId);
      refetchResult.fold(
        (fetchError) {
          emit(state.copyWith(isLoading: false, errorMessage: fetchError));
          showCustomSnackbar(
            context: context,
            message: 'Updated, but failed to refresh user: $fetchError',
            type: SnackbarType.error,
          );
        },
        (fetchedUser) {
          emit(state.copyWith(
            isLoading: false,
            user: fetchedUser is OtherUserModel ? fetchedUser as UserModel : null,
            newPassword: '',
            confirmPassword: '',
            tfaPendingValue: fetchedUser?.tfaEnabled ?? false,
          ));
          if (error != null) {
            showCustomSnackbar(
              context: context,
              message: error,
              type: SnackbarType.error,
            );
          } else {
            showCustomSnackbar(
              context: context,
              message: (tfaUpdated ? '2FA Updated! ' : '') + (passwordUpdated ? 'Password Updated!' : ''),
              type: SnackbarType.success,
            );
          }
        },
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      showCustomSnackbar(
        context: context,
        message: 'Failed: $e',
        type: SnackbarType.error,
      );
    }
  }
}