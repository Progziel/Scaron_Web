import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/presentation/view/settings/components/notification_preferences/notification_preferences.dart' show NotificationPreferences;

class SettingsState {
  UserModel user;
  bool isLoading;
  bool isPasswordLoading;
  bool isChangingPassword;


  SettingsState({
    required this.user,
    this.isLoading = false,
    this.isChangingPassword = false,
    this.isPasswordLoading = false,

  });

  factory SettingsState.empty() => SettingsState(
        user: UserModel(),
   
      );

  copyWith({
    UserModel? user,
    bool? isLoading,
    bool? isPasswordLoading,
    bool? isChangingPassword,
    String? profileUrl,
   
  }) =>
      SettingsState(
        user: user ?? this.user,
        isLoading: isLoading ?? this.isLoading,
        isPasswordLoading: isPasswordLoading ?? this.isPasswordLoading,
        isChangingPassword: isChangingPassword ?? this.isChangingPassword,
       
      );
}
