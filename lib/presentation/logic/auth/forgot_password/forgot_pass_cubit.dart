import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/utils/validation_util.dart';
import '../../../../data/repositories/auth_repository/auth_repository.dart';
import '../../../../initializer.dart';
import '../../../../navigation/app_navigation.dart';
import '../../../../navigation/route_name.dart';
import 'forgot_pass_state.dart';


class   ForgotPassCubit extends Cubit<ForgotPassState> {

  final authRepository = sl<AuthRepository>();
  ForgotPassCubit() : super(ForgotPassState.initial());

  void updateEmail(String email) {
    emit(
      state.copyWith(email: email, isFormValid: Validators.isValidEmail(email)),
    );
  }

  void  onForgotPass(BuildContext context) {
    emit(state.copyWith(isLoading: true));
    final isEmailValid = Validators.isValidEmail(state.email);
    final isFormValid = isEmailValid;
    emit(state.copyWith(showErrors: true));
    if (!isFormValid) {
      emit(state.copyWith(isLoading: false));
      return;
    }
    authRepository
        .forgetPassword(email: state.email)
        .then(
          (response) => response.fold(
            (error) {
              emit(state.copyWith(isLoading: false));
              showCustomSnackbar(
                context: context,
                message: StringKeys.forgotPassError,
                type: SnackbarType.error,
              );
            },
            (success) {
              emit(state.copyWith(isLoading: false));
              showCustomSnackbar(
                context: context,
                message: StringKeys.forgotPassSuccess,
                type: SnackbarType.success,
              );
              AppNavigation.pushNamed(
                RouteName.verifyOtp,  
                pathParameters: {'email': state.email},
              );
            },
          ),
        );
  }
}
