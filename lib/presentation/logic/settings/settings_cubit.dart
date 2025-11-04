// settings_cubit.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/data/repositories/user_repository/user_repository.dart';
import 'package:elios_app/presentation/logic/settings/settings_state.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'dart:developer' as developer;

class SettingsCubit extends Cubit<SettingsState> {
  final userRepository = UserRepository();
  final currentPassword = TextEditingController();
  final newPassword = TextEditingController();
  
  // Controllers for edit account fields
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneNumberController;
  late TextEditingController roleController;
  late TextEditingController underRoleController;
  late TextEditingController underNameController;

  SettingsCubit() : super(SettingsState.empty()) {
    _initializeControllers();
    fetchUserById();
  }

  void _initializeControllers() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneNumberController = TextEditingController();
    roleController = TextEditingController();
    underRoleController = TextEditingController();
    underNameController = TextEditingController();
  }

  Future<void> fetchUserById({bool showLoading = true}) async {
    if (showLoading) {
      emit(state.copyWith(isLoading: true));
    }
    
    final response = await userRepository.getUserById(
      userId: localStorage.getUser()?.id ?? '',
    );
    
    response.fold(
      (error) {
        developer.log('Error fetching user: $error', name: 'SettingsCubit');
        emit(state.copyWith(isLoading: false));
      },
      (result) {
        // Populate controllers with fetched data
        nameController.text = result.name ?? '';
        emailController.text = result.email ?? '';
        phoneNumberController.text = result.phoneNumber ?? '';
        
        // Set role fields
        roleController.text = result.role != null ? userRoleToString(result.role!) : '';
        underRoleController.text = result.underRole != null ? userRoleToString(result.underRole!) : '';
        underNameController.text = result.underName ?? '';

        developer.log('User fetched: ${result.toJson()}', name: 'SettingsCubit');

        emit(state.copyWith(
          isLoading: false,
          user: result,
        ));
      },
    );
  }

  void onUpdateUser(BuildContext context) async {
    emit(state.copyWith(isUpdateLoading: true));

    final userModel = UserModel(
      id: state.user.id ?? localStorage.getUser()?.id,
      name: nameController.text,
      email: emailController.text,
      phoneNumber: phoneNumberController.text,
      profileImage: state.user.profileImage,
      role: state.user.role,
      underRole: state.user.underRole,
      underName: state.user.underName,
      parentId: state.user.parentId,
      isActive: state.user.isActive ?? true,
      accessToken: state.user.accessToken,
      refreshToken: state.user.refreshToken,
      TFA_enabled: state.user.TFA_enabled,
      allowDeviceCreation: state.user.allowDeviceCreation,
      allowUserCreation: state.user.allowUserCreation,
      allowPlantCreation: state.user.allowPlantCreation,
    );

    AppLogger.success('Updating User Model: ${userModel.toUpdateJson()}');

    final response = await userRepository.updateUser(userModel: userModel);
    response.fold(
      (error) {
        showCustomSnackbar(
          context: context,
          message: error,
          type: SnackbarType.error,
        );
        emit(state.copyWith(isUpdateLoading: false));
      },
      (result) {
        showCustomSnackbar(
          context: context,
          message: StringKeys.updatedSuccess,
          type: SnackbarType.success,
        );
        emit(state.copyWith(
          isUpdateLoading: false,
          user: result,
        ));
        // Refresh the data after update
        fetchUserById(showLoading: false);
      },
    );
  }

  @override
  Future<void> close() {
    currentPassword.dispose();
    newPassword.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    roleController.dispose();
    underRoleController.dispose();
    underNameController.dispose();
    return super.close();
  }
}
