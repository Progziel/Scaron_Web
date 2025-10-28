// settings_cubit.dart
import 'package:elios_app/presentation/view/settings/components/notification_preferences/notification_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/data/repositories/user_repository/user_repository.dart';
import 'package:elios_app/presentation/logic/settings/settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final userRepository = UserRepository();
  final currentPassword = TextEditingController();
  final newPassword = TextEditingController();

  SettingsCubit() : super(SettingsState.empty()) {
    // Load notification preferences when cubit is initialized

  }



  @override
  Future<void> close() {
    currentPassword.dispose();
    newPassword.dispose();
    return super.close();
  }
}
