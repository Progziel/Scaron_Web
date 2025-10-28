

import '../../../../data/models/notification/notification_pref_model.dart';

class NotificationPreferencesState {
  final bool isLoading;
  final bool isUpdateLoading;
  final String? errorMessage;
  final NotificationPreferencesModel? preferences;

  NotificationPreferencesState({
    this.isLoading = false,
    this.isUpdateLoading = false,
    this.errorMessage,
    this.preferences,
  });

  factory NotificationPreferencesState.initial() {
    return NotificationPreferencesState(
      preferences: NotificationPreferencesModel(
        allowDeviceAlerts: false,
        allowFirmwareAlerts: false,
        allowLoginAlerts: false,
      ),
    );
  }

  NotificationPreferencesState copyWith({
    bool? isLoading,
    bool? isUpdateLoading,
    String? errorMessage,
    NotificationPreferencesModel? preferences,
  }) {
    return NotificationPreferencesState(
      isLoading: isLoading ?? this.isLoading,
      isUpdateLoading: isUpdateLoading ?? this.isUpdateLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      preferences: preferences ?? this.preferences,
    );
  }
}