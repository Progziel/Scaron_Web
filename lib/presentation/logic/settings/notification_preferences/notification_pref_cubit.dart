import 'package:elios_app/initializer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'dart:developer' as developer;
import '../../../../data/models/notification/notification_pref_model.dart';
import '../../../../data/repositories/notification_repository/notification_repository.dart';
import 'notification_pref_state.dart';

class NotificationPreferencesCubit extends Cubit<NotificationPreferencesState> {
  final notificationRepository = sl<NotificationRepository>();

  NotificationPreferencesCubit()
      : super(NotificationPreferencesState.initial());

  void init() {
    fetchNotificationPreferences();
  }

  Future<void> fetchNotificationPreferences({bool showLoading = true}) async {
    if (showLoading) {
      emit(state.copyWith(isLoading: true));
    }
    final userId = localStorage.getUser()?.id ?? '';
    if (userId.isEmpty) {
      emit(
          state.copyWith(isLoading: false, errorMessage: 'User not logged in'));
      return;
    }
    final response =
        await notificationRepository.getNotificationPreferences(userId: userId);

    response.fold(
      (error) {
        developer.log('Error fetching notification preferences: $error',
            name: 'NotificationPreferencesCubit');
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (preferences) {
        developer.log(
            'Notification preferences fetched: ${preferences.toJson()}',
            name: 'NotificationPreferencesCubit');
        final updatedPreferences = NotificationPreferencesModel(
          allowDeviceAlerts: preferences.allowDeviceAlerts,
          allowFirmwareAlerts: preferences.allowFirmwareAlerts,
          allowLoginAlerts: preferences.allowLoginAlerts,
          userId: userId,
        );
        emit(state.copyWith(
            isLoading: false,
            preferences: updatedPreferences,
            errorMessage: null));
      },
    );
  }

  Future<void> updateNotificationPreferences(
      NotificationPreferencesModel preferences) async {
    final previousPrefs = state.preferences;

    // Optimistic update: immediately reflect toggle in UI
    emit(
      state.copyWith(
        preferences: previousPrefs?.copyWith(
          allowDeviceAlerts: preferences.allowDeviceAlerts,
          allowFirmwareAlerts: preferences.allowFirmwareAlerts,
          allowLoginAlerts: preferences.allowLoginAlerts,
        ),
        isUpdateLoading: true,
        errorMessage: null,
      ),
    );

    final userId = localStorage.getUser()?.id ?? '';
    developer.log('User ID from localStorage: $userId',
        name: 'NotificationPreferencesCubit');

    if (userId.isEmpty) {
      emit(state.copyWith(
          isUpdateLoading: false,
          errorMessage: 'User ID is missing. Please log in.',
          preferences: previousPrefs));
      return;
    }

    final updatedPreferences = NotificationPreferencesModel(
      allowDeviceAlerts: preferences.allowDeviceAlerts,
      allowFirmwareAlerts: preferences.allowFirmwareAlerts,
      allowLoginAlerts: preferences.allowLoginAlerts,
      userId: userId,
    );
    developer.log('Sending preferences: ${updatedPreferences.toJson()}',
        name: 'NotificationPreferencesCubit');

    final response = await notificationRepository.updateNotificationPreferences(
      userId: userId,
      preferences: updatedPreferences,
    );

    response.fold(
      (error) {
        developer.log('Error updating notification preferences: $error',
            name: 'NotificationPreferencesCubit');
        emit(state.copyWith(
            isUpdateLoading: false,
            errorMessage: error,
            preferences: previousPrefs));
      },
      (updatedPreferences) {
        AppLogger.success(
            'Notification preferences updated: ${updatedPreferences.toJson()}');
        emit(state.copyWith(
            isUpdateLoading: false,
            preferences: updatedPreferences,
            errorMessage: null));
      },
    );
  }
}
