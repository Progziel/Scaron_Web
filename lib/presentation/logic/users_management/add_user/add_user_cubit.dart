import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/data/repositories/multi_repository/multi_repo.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/models/multi_user_model/multi_user_model.dart';
import '../../upload_images/upload_images_cubit.dart';
import 'add_user_event.dart';
import 'add_user_state.dart';
import 'dart:developer' as developer;

class AddUserCubit extends Cubit<AddUserState> {
  final plantRepository = PlantRepository();
  final multiUserRepository = MultiUserRepository();

  AddUserCubit() : super(AddUserState.initial());

  // Method to initialize with Customer role when coming from add plant
  void initializeForAddPlant() {
    updateUserRole('Customer');
  }

  // Method to set fromAddPlant flag
  void setFromAddPlant(bool value) {
    emit(state.copyWith(fromAddPlant: value));
  }

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();

  void updateFullName(String value) {
    emit(state.copyWith(fullName: value));
  }

  void updateEmail(String value) {
    emit(state.copyWith(email: value));
  }

  void updatePhone(String value) {
    emit(state.copyWith(phone: value));
  }

  void updatePassword(String value) {
    emit(state.copyWith(password: value));
  }

  void updateConfirmPassword(String value) {
    emit(state.copyWith(confirmPassword: value));
  }

  void updateUserRole(String role) {
    developer.log('Selected User Role: $role', name: 'AddUserCubit');

    final availableRoles = _getAvailableRolesForUserRole(role);

    developer.log(
      'Available Assign Under Roles: $availableRoles',
      name: 'AddUserCubit',
    );

    emit(
      state.copyWith(
        selectedUserRole: role,
        selectedAssignUnderRole: null,
        selectedAssignUnderName: null,
        selectedAssignUnderNameId: null,
        availableAssignUnderRoles: availableRoles,
        availableAssignUnderNames: [],
      ),
    );
  }

  void updateAssignUnderRole(String role) async {
    developer.log('Selected Assign Under Role: $role', name: 'AddUserCubit');

    emit(state.copyWith(
      selectedAssignUnderRole: role,
      selectedAssignUnderName: null,
      selectedAssignUnderNameId: null,
      isLoading: true,
    ));

    await getUserListByRole(role);
  }

  Future<void> getUserListByRole(String role) async {
    developer.log('Fetching users for role: $role', name: 'AddUserCubit');

    final response = await plantRepository.getPlantUserList(role: role);

    response.fold(
      (error) {
        developer.log('Error fetching users: $error', name: 'AddUserCubit');
        emit(state.copyWith(
          isLoading: false,
          availableAssignUnderNames: [],
          errorMessage: error,
        ));
      },
      (result) {
        developer.log(
          'Fetched ${result.data?.length ?? 0} users',
          name: 'AddUserCubit',
        );
        emit(state.copyWith(
          isLoading: false,
          availableAssignUnderNames: result.data ?? [],
          errorMessage: null,
        ));
      },
    );
  }

  void updateAssignUnderName(String userId, String userName) {
    developer.log(
      'Selected Assign Under Name: $userName (ID: $userId)',
      name: 'AddUserCubit',
    );

    emit(state.copyWith(
      selectedAssignUnderName: userName,
      selectedAssignUnderNameId: userId,
    ));
  }

  List<String> _getAvailableRolesForUserRole(String userRole) {
    switch (userRole) {
      case 'Customer':
        return ['INSTALLER'];
      case 'Installer':
        return ['ADMIN', 'SUB_ADMIN', 'DISTRIBUTOR'];
      case 'Distributor':
        return ['SUB_ADMIN'];
      case 'Sub Admin':
        return ['ADMIN'];
      case 'Admin':
        return [];
      default:
        return [];
    }
  }

  String _mapRoleToApiFormat(String role) {
    switch (role) {
      case 'Admin':
        return 'ADMIN';
      case 'Sub Admin':
        return 'SUB_ADMIN';
      case 'Distributor':
        return 'DISTRIBUTOR';
      case 'Installer':
        return 'INSTALLER';
      case 'Customer':
        return 'CUSTOMER';
      default:
        return role.toUpperCase();
    }
  }

  void onRegister(BuildContext context) async {
    final uploadImageCubit = context.read<UploadImageCubit>();

    final String? userImage = uploadImageCubit.state.profileImageUrl;

    emit(state.copyWith(isLoading: true));
    final createModel = CreateMultiUserModel(
      imageUrl: userImage ?? '',
      fullName: state.fullName,
      email: state.email,
      phone: state.phone,
      password: state.password,
      confirmPassword: state.confirmPassword,
      role: state.selectedUserRole ?? '',
      parentId: state.selectedAssignUnderNameId ?? '',
    );

    final (isValid, errorMessage) = createModel.validate();

    if (!isValid) {
      showCustomSnackbar(
        context: context,
        message: errorMessage,
        type: SnackbarType.error,
      );
      emit(state.copyWith(isLoading: false));
      return;
    }
    // Call API
    final response = await multiUserRepository.createMultiUser(
      email: state.email,
      password: state.password,
      fullName: state.fullName,
      phone: state.phone,
      imageUrl: userImage ?? '',
      role: _mapRoleToApiFormat(state.selectedUserRole ?? ''),
      parentId: state.selectedAssignUnderNameId ?? '',
    );

    response.fold(
      (error) {
        developer.log('Error: $error', name: 'AddUserCubit');
        showCustomSnackbar(
          context: context,
          message: error,
          type: SnackbarType.error,
        );
        emit(state.copyWith(isLoading: false));
      },
      (result) {
        emit(state.copyWith(isLoading: false));
        showCustomSnackbar(
          context: context,
          message: 'User created successfully!',
          type: SnackbarType.success,
        );
        EventBus().fire(UserCreatedEvent(
          userId: result.id ?? '',
          userName: result.fullName ?? '',
          email: result.email ?? '',
        ));

        // Store fromAddPlant flag before clearing fields (since clearAllFields resets state)
        final wasFromAddPlant = state.fromAddPlant;

        clearAllFields(context);

        // Navigate based on fromAddPlant flag (use stored value since state was cleared)
        developer.log(
            'Navigating after user creation. fromAddPlant: $wasFromAddPlant',
            name: 'AddUserCubit');

        if (wasFromAddPlant) {
          // Case 1: Came from add plant page
          // Pop back to add plant screen
          // EventBus listener in AddPlantScreen will automatically switch to tab 1 (Assign User tab)
          developer.log('Popping back to add plant screen',
              name: 'AddUserCubit');
          if (AppNavigation.canPop()) {
            AppNavigation.pop(true); // Return true to indicate user was created
          } else {
            // If can't pop, navigate to add plant route
            developer.log('Cannot pop, navigating to addplant route',
                name: 'AddUserCubit');
            AppNavigation.popUntil(RouteName.addplant);
          }
        } else {
          // Case 2: Came from users route (user management page)
          // Navigate to users route to show the users list
          // popUntil uses goNamed internally, so it works even if route was replaced with pushReplacementNamed
          developer.log('Navigating to users route', name: 'AddUserCubit');
          AppNavigation.popUntil(RouteName.users);
        }
      },
    );
  }

  void clearAllFields(BuildContext context) {
    final uploadImageCubit = context.read<UploadImageCubit>();

    // Preserve fromAddPlant flag when clearing fields
    final preservedFromAddPlant = state.fromAddPlant;

    uploadImageCubit.clearAllImages();
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    phoneController.clear();

    // Clear all fields but preserve fromAddPlant flag
    emit(AddUserState.initial().copyWith(fromAddPlant: preservedFromAddPlant));

    developer.log('All fields cleared', name: 'AddUserCubit');
  }
}
