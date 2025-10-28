

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../core/utils/utils.dart';
import '../../../../data/models/user_model/user_model.dart';
import '../../../../data/repositories/user_repository/session_repository.dart';
import '../../../../data/repositories/user_repository/user_repository.dart';

import '../../../../initializer.dart';
import 'security_state.dart';

class SecurityCubit extends Cubit<SecurityState> {
  final userRepository = sl<UserRepository>();
  final sessionRepository = sl<SessionRepository>();

  SecurityCubit() : super(SecurityState.initial()) {
    // Fetch sessions on initialization
    fetchActiveSessions();
  }

  void toggleTFA(BuildContext context, bool value) async {
    emit(state.copyWith(isLoading: true));
    final userModel = UserModel(
      id: localStorage.getUser()?.id,
      TFA_enabled: value,
    );
    try {
      await userRepository.updateUser(userModel: userModel);
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: 'Failed to update TFA: $e'));
    }
  }

  Future<void> fetchActiveSessions({bool showLoading = true}) async {
    if (showLoading) {
      emit(state.copyWith(isLoading: true));
    }
    final response = await sessionRepository.getActiveSessions();
    response.fold(
      (error) {
        AppLogger.info('Error fetching Sessions Info: $error');
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (result) {
        AppLogger.info('Sessions Info fetched: ${result.toJson()}');
        emit(
          state.copyWith(
            isLoading: false,
            sessions: result.sessions ?? [], // Update sessions in state
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> logoutAllSessions(context) async {
    emit(state.copyWith(isLoading: true));
    final response = await sessionRepository.logOutAllSessions();
    response.fold(
      (error) {
        AppLogger.info('Error logging out sessions: $error');
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (success) {
        AppLogger.success(StringKeys.sessionLogoutSuccess);
        showCustomSnackbar(context: context, message: StringKeys.sessionLogoutSuccess,type: SnackbarType.success);
        Initializer.logOut();
        emit(
          state.copyWith(
            isLoading: false,
            sessions: [],
            errorMessage: null,
          ),
        );
      },
    );
  }
}