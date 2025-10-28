// settings_cubit.dart
import 'package:elios_app/presentation/view/settings/components/notificationpreferences/notificationpreferences.dart';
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
    _loadNotificationPreferences();
  }

  // Load notification preferences from storage/API
  Future<void> _loadNotificationPreferences() async {
    try {
      // You can implement this based on your data source
      // For now, using default values
      final preferences = NotificationPreferences();
      emit(state.copyWith(notificationPreferences: preferences));
    } catch (e) {
      debugPrint('Failed to load notification preferences: $e');
    }
  }

  void updateNotificationPreference(String key, bool value) {
    final currentPrefs =
        state.notificationPreferences ?? NotificationPreferences();
    NotificationPreferences updatedPrefs;

    switch (key) {
      case 'device_alerts':
        updatedPrefs = currentPrefs.copyWith(deviceAlerts: value);
        break;
      case 'firmware_updates':
        updatedPrefs = currentPrefs.copyWith(firmwareUpdates: value);
        break;
      case 'login_notifications':
        updatedPrefs = currentPrefs.copyWith(loginNotifications: value);
        break;
      case 'system_notifications':
        updatedPrefs = currentPrefs.copyWith(systemNotifications: value);
        break;
      case 'security_notifications':
        updatedPrefs = currentPrefs.copyWith(securityNotifications: value);
        break;
      default:
        return;
    }

    emit(state.copyWith(notificationPreferences: updatedPrefs));
  }

  @override
  Future<void> close() {
    currentPassword.dispose();
    newPassword.dispose();
    return super.close();
  }
}
