

import '../../../../data/models/user_model/user_model.dart';

class UserProfileState {
  final bool isLoading;
  final bool isUpdateLoading;
  
  final String? errorMessage;

  final UserModel? user;

  UserProfileState({
    this.isLoading = false,
    this.isUpdateLoading = false,
    this.errorMessage,

    this.user,
  });

  factory UserProfileState.initial() {
    return UserProfileState();
  }

  UserProfileState copyWith({
    bool? isLoading,
    bool? isUpdateLoading,
    String? errorMessage,
    String? localImage,
    UserModel? user,
  }) {
    return UserProfileState(
      isLoading: isLoading ?? this.isLoading,
      isUpdateLoading: isUpdateLoading ?? this.isUpdateLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    
      user: user ?? this.user,
    );
  }
}