import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/conversion_utils.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/utils/validation_util.dart';
import '../../../../data/repositories/auth_repository/auth_repository.dart';
import '../../../../di/app_service_locator.dart';
import '../../../../initializer.dart';
import '../../../../navigation/app_navigation.dart';
import '../../../../navigation/route_name.dart';
import 'two_fac_code_state.dart';


class TwoFacCodeCubit extends Cubit<TwoFacCodeState> {
  Timer? _timer;
  final authRepository = sl<AuthRepository>();
  TwoFacCodeCubit() : super(TwoFacCodeState.initial());

  void updateOtp(String code) {
    emit(
      state.copyWith(otpCode: code, isOtpValid: Validators.isValidOtp(code)),
    );
  }

  void startResendTimer(BuildContext context, String email) {
    authRepository
        .resendOtp(email: email)
        .then(
          (response) => response.fold(
            (error) {
              showCustomSnackbar(
                context: context,
                message: error,
                type: SnackbarType.error,
              );
            },
            (success) {
              showCustomSnackbar(
                context: context,
                message: StringKeys.oTpResendSuccess,
                type: SnackbarType.success,
              );
              emit(state.copyWith(resendAvailable: false, timerSeconds: 30));
              _timer?.cancel();
              _timer = Timer.periodic(Duration(seconds: 1), (timer) {
                if (state.timerSeconds <= 1) {
                  _timer?.cancel();
                  emit(state.copyWith(resendAvailable: true, timerSeconds: 0));
                } else {
                  emit(state.copyWith(timerSeconds: state.timerSeconds - 1));
                }
              });
            },
          ),
        );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

  void onVerifyAccount(BuildContext context, String email) {
    emit(state.copyWith(isLoading: true));
    if (state.otpCode.isEmpty) {
      showCustomSnackbar(
        context: context,
        message: StringKeys.otpEmptyError,
        type: SnackbarType.error,
      );
      emit(state.copyWith(isLoading: false));
    } else {
      authRepository
          .verifyOtp(email: email, otp: ConversionUtils.toInt(state.otpCode))
          .then(
            (response) => response.fold(
              (error) {
                emit(state.copyWith(isLoading: false));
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
                  message: StringKeys.otpSuccess,
                  type: SnackbarType.success,
                );
                AppNavigation.popUntil(RouteName.dashboard);
                AppServiceLocator.dispose();
                Initializer.refreshSession();
              },
            ),
          );
    }
  }
}
