import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/presentation/view/settings/components/notificationpreferences/notificationpreferences.dart' show NotificationPreferences;

class SettingsState {
  UserModel user;
  bool isLoading;
  bool isPasswordLoading;
  bool isChangingPassword;
  NotificationPreferences? notificationPreferences;

  SettingsState({
    required this.user,
    this.isLoading = false,
    this.isChangingPassword = false,
    this.isPasswordLoading = false,
    this.notificationPreferences,
  });

  factory SettingsState.empty() => SettingsState(
        user: UserModel(),
        notificationPreferences: NotificationPreferences(),
      );

  copyWith({
    UserModel? user,
    bool? isLoading,
    bool? isPasswordLoading,
    bool? isChangingPassword,
    String? profileUrl,
    NotificationPreferences? notificationPreferences,
  }) =>
      SettingsState(
        user: user ?? this.user,
        isLoading: isLoading ?? this.isLoading,
        isPasswordLoading: isPasswordLoading ?? this.isPasswordLoading,
        isChangingPassword: isChangingPassword ?? this.isChangingPassword,
        notificationPreferences: notificationPreferences ?? this.notificationPreferences,
      );
}
