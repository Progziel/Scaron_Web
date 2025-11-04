import 'package:elios_app/data/models/user_model/user_model.dart';

class SettingsState {
  UserModel user;
  bool isLoading;
  bool isPasswordLoading;
  bool isChangingPassword;
  bool isUpdateLoading;

  SettingsState({
    required this.user,
    this.isLoading = false,
    this.isChangingPassword = false,
    this.isPasswordLoading = false,
    this.isUpdateLoading = false,
  });

  factory SettingsState.empty() => SettingsState(
        user: UserModel(),
      );

  copyWith({
    UserModel? user,
    bool? isLoading,
    bool? isPasswordLoading,
    bool? isChangingPassword,
    bool? isUpdateLoading,
    String? profileUrl,
  }) =>
      SettingsState(
        user: user ?? this.user,
        isLoading: isLoading ?? this.isLoading,
        isPasswordLoading: isPasswordLoading ?? this.isPasswordLoading,
        isChangingPassword: isChangingPassword ?? this.isChangingPassword,
        isUpdateLoading: isUpdateLoading ?? this.isUpdateLoading,
      );
}
