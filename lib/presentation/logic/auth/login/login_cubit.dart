import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/logic/auth/login/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/repositories/auth_repository/auth_repository.dart';

class LoginCubit extends Cubit<LoginState> {
  final authRepository = AuthRepository();
  String email = "";
  String password = "";

  LoginCubit() : super(LoginState.initial());

  void updateEmail(String email) {
    this.email = email;
  }

  void updatePassword(String password) {
    this.password = password;
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  void toggleRememberMe() {
    final newValue = !state.isRemember;
    localStorage.setRemember(newValue);
    emit(state.copyWith(isRemember: newValue));
  }

  void onLogin(BuildContext context) {
    emit(state.copyWith(isLoading: true));

    authRepository.login(email: email, password: password).then(
          (response) => response.fold(
            (error) {
              emit(state.copyWith(isLoading: false));
              showCustomSnackbar(
                context: context,
                message: error,
                type: SnackbarType.error,
              );

              if (error ==
                  "Email not verified. A new OTP has been sent to your email. Please verify your email.") {
                AppNavigation.pushNamed(
                  RouteName.verifyOtp,
                  extra: {'isRegistered': true, 'email': email},
                );
              }
            },
            (loginStatus) {
              emit(state.copyWith(isLoading: false));

              if (loginStatus == LoginStatus.requiresOtp) {
                showCustomSnackbar(
                  context: context,
                  message: "OTP sent to your email. Please verify.",
                  type: SnackbarType.info,
                );

                AppNavigation.pushReplacementNamed(
                  RouteName.twoFacOtp,
                  pathParameters: {'email': email},
                );
              } else {
                showCustomSnackbar(
                  context: context,
                  message: StringKeys.loginSuccess,
                  type: SnackbarType.success,
                );

                AppNavigation.pushReplacementNamed(RouteName.dashboard);
              }
            },
          ),
        );
  }

  
}
