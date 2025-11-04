import 'package:elios_app/data/models/user_model/other_user_model.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
class UpdateUserState {
  final OtherUserModel? user;
  final bool isLoading;
  final bool isUpdateLoading;
  final bool showErrors;
  final String? errorMessage;

  const UpdateUserState({
    this.user,
    this.isLoading = false,
    this.isUpdateLoading = false,
    this.showErrors = false,
    this.errorMessage,
  });

  factory UpdateUserState.initial() {
    return const UpdateUserState();
  }

  // ✅ BASIC copyWith - for loading/error states
  UpdateUserState copyWith({
    OtherUserModel? user,
    bool? isLoading,
    bool? isUpdateLoading,
    bool? showErrors,
    String? errorMessage,
  }) {
    return UpdateUserState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      isUpdateLoading: isUpdateLoading ?? this.isUpdateLoading,
      showErrors: showErrors ?? this.showErrors,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  // ✅ NEW: Permissions copyWith - for AccessPermissionTab
  UpdateUserState copyWithPermissions({
    bool? allowDeviceCreation,
    bool? allowUserCreation,
    bool? allowPlantCreation,
  }) {
    // ✅ FIXED: Properly handle null vs false values
    // If value is explicitly passed (true or false), use it
    // If null is passed, keep existing value
    final updatedUser = user?.copyWith(
<<<<<<< HEAD
      allowDeviceCreation: allowDeviceCreation != null ? allowDeviceCreation : user?.allowDeviceCreation,
      allowUserCreation: allowUserCreation != null ? allowUserCreation : user?.allowUserCreation,
      allowPlantCreation: allowPlantCreation != null ? allowPlantCreation : user?.allowPlantCreation,
=======
   allowDeviceCreation: allowDeviceCreation ?? this.allowDeviceCreation,
    allowUserCreation: allowUserCreation ?? this.allowUserCreation,
    allowPlantCreation: allowPlantCreation ?? this.allowPlantCreation,
>>>>>>> 730e6a50af1b337834b274b20859e4248ed03fae
    );

    return UpdateUserState(
      user: updatedUser ?? this.user,
      isLoading: this.isLoading,
      isUpdateLoading: this.isUpdateLoading,
      showErrors: this.showErrors,
      errorMessage: this.errorMessage,
    );
  }

  // ✅ NEW: TFA copyWith - for SecurityTab
  UpdateUserState copyWithTFA({
    bool? tfaEnabled,
  }) {
    final updatedUser = user?.copyWith(
      tfaEnabled: tfaEnabled ?? user?.tfaEnabled,
    );

    return UpdateUserState(
      user: updatedUser ?? this.user,
      isLoading: this.isLoading,
      isUpdateLoading: this.isUpdateLoading,
      showErrors: this.showErrors,
      errorMessage: this.errorMessage,
    );
  }

  // ✅ HELPER: Get current permission values
  bool get allowDeviceCreation => user?.allowDeviceCreation ?? false;
  bool get allowUserCreation => user?.allowUserCreation ?? false;
  bool get allowPlantCreation => user?.allowPlantCreation ?? false;
  bool get tfaEnabled => user?.tfaEnabled ?? false;

  // ✅ HELPER: Check if user data is loaded
  bool get isUserLoaded => user != null;

  // ✅ HELPER: Get user display name
  String get userName => user?.name ?? '';

  // ✅ HELPER: Get user email
  String get userEmail => user?.email ?? '';

  // ✅ HELPER: Get user phone
  String get userPhone => user?.phoneNumber ?? '';

  // ✅ HELPER: Get user role display
  String get userRoleDisplay => _mapRoleToDisplay(user?.role);

  // ✅ HELPER: Get under role display
  String get underRoleDisplay => _mapRoleToDisplay(user?.underRole);

  // ✅ PRIVATE: Role mapping helper
  String _mapRoleToDisplay(UserRole? role) {
    if (role == null) return '';
    switch (role) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.subAdmin:
        return 'Sub Admin';
      case UserRole.distributor:
        return 'Distributor';
      case UserRole.installer:
        return 'Installer';
      case UserRole.endUser:
        return 'Customer';
      default:
        return 'Unknown';
    }
  }
}