
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_cubit.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'dart:developer' as developer;
import '../../../../initializer.dart';
import 'edit_user_state.dart';
import '../../../../data/models/user_model/other_user_model.dart';
import '../../../../data/models/user_model/user_model.dart';
import '../../../../data/repositories/user_repository/other_user_repository.dart';

class UpdateUserCubit extends Cubit<UpdateUserState> {
  final otherUserRepository = sl<OtherUserRepository>();
  final uploadImageCubit = UploadImageCubit();
  
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneNumberController;
  late TextEditingController addressController;
  late TextEditingController roleController;
  late TextEditingController underRoleController;
  late TextEditingController underNameController;
  
  final String userId;

  UpdateUserCubit({required this.userId}) : super(UpdateUserState.initial()) {
    _initializeControllers();
    // Automatically fetch user data when cubit is created
    init();
  }

  void _initializeControllers() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneNumberController = TextEditingController();
    addressController = TextEditingController();
    roleController = TextEditingController();
    underRoleController = TextEditingController();
    underNameController = TextEditingController();
  }

  void init() {
    fetchUserById();
  }

  Future<void> fetchUserById({bool showLoading = true}) async {
    if (showLoading) {
      emit(state.copyWith(isLoading: true));
    }
    
    final response = await otherUserRepository.getOtherUserById(userId: userId);
    response.fold(
      (error) {
        developer.log('Error fetching user: $error', name: 'UpdateUserCubit');
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (result) {
        // ✅ Populate ALL controllers
        nameController.text = result.name ?? '';
        emailController.text = result.email ?? '';
        phoneNumberController.text = result.phoneNumber ?? '';
        addressController.text = result.address ?? '';
        roleController.text = _mapApiRoleToUiString(userRoleToString(result.role ?? UserRole.endUser));
        underRoleController.text = _mapApiRoleToUiString(userRoleToString(result.underRole ?? UserRole.endUser));
        underNameController.text = result.underName ?? '';
        
        // ✅ Properly set profile image using cubit method
        if (result.profileImage != null && result.profileImage!.isNotEmpty) {
          uploadImageCubit.setInitialImages(singleImageUrl: result.profileImage);
        }

        // ✅ Create updated user model with ALL fields
        final updateUser = OtherUserModel.fromOtherUserModel(result);
        
        emit(state.copyWith(
          user: updateUser,
          isLoading: false,
          errorMessage: null,
        ));

        AppLogger.success('User fetched with permissions: ${result.toJson()}');
      },
    );
  }

  String _mapApiRoleToUiString(String apiRole) {
    switch (apiRole) {
      case 'ADMIN':
        return 'Admin';
      case 'SUB_ADMIN':
        return 'Sub Admin';
      case 'DISTRIBUTOR':
        return 'Distributor';
      case 'INSTALLER':
        return 'Installer';
      case 'CUSTOMER':
        return 'Customer';
      default:
        return apiRole;
    }
  }

  // ✅ NEW: Update Permissions Method
  void updatePermissions({
    bool? allowDeviceCreation,
    bool? allowUserCreation,
    bool? allowPlantCreation,
  }) {
<<<<<<< HEAD
    AppLogger.info('[updatePermissions] Current permissions: '
          'Device: ${state.user?.allowDeviceCreation}, '
          'User: ${state.user?.allowUserCreation}, '
          'Plant: ${state.user?.allowPlantCreation}');
    AppLogger.info('[updatePermissions] Changing: '
          '${allowDeviceCreation != null ? 'Device=$allowDeviceCreation' : ''} '
          '${allowUserCreation != null ? 'User=$allowUserCreation' : ''} '
          '${allowPlantCreation != null ? 'Plant=$allowPlantCreation' : ''}');
=======
   
>>>>>>> 730e6a50af1b337834b274b20859e4248ed03fae

    final newState = state.copyWithPermissions(
      allowDeviceCreation: allowDeviceCreation,
      allowUserCreation: allowUserCreation,
      allowPlantCreation: allowPlantCreation,
<<<<<<< HEAD
    );
    
    emit(newState);
    
    AppLogger.success('[updatePermissions] New permissions after update: '
          'Device: ${newState.user?.allowDeviceCreation}, '
          'User: ${newState.user?.allowUserCreation}, '
          'Plant: ${newState.user?.allowPlantCreation}');
=======
    ));
   
>>>>>>> 730e6a50af1b337834b274b20859e4248ed03fae
  }

// ✅ FIXED: Toggle TFA Method
Future<void> toggleTFA(BuildContext context, bool value) async {
  emit(state.copyWith(isUpdateLoading: true));

  final updateModel = OtherUserModel(
    id: userId,
    tfaEnabled: value,
  );

  final response = await otherUserRepository.otherUserUpdate(updateModel: updateModel);
  response.fold(
    (error) {
      AppLogger.error('TFA update failed: $error');
      showCustomSnackbar(context: context, message: error, type: SnackbarType.error);
      emit(state.copyWith(isUpdateLoading: false));
    },
    (success) {
      // ✅ FIXED: Use copyWithTFA (NOT copyWithPermissions)
      emit(state.copyWithTFA(tfaEnabled: value));
      showCustomSnackbar(
        context: context,
        message: value ? 'TFA Enabled' : 'TFA Disabled',
        type: SnackbarType.success,
      );
      AppLogger.success('TFA updated: $value');
    },
  );
}

  // ✅ UPDATED: Complete User Update with ALL Fields
  void onUpdateUser(BuildContext context) async {
    final String? userImage = uploadImageCubit.state.profileImageUrl ?? state.user?.profileImage;

    emit(state.copyWith(isUpdateLoading: true));

    // ✅ Include ALL fields in update
    final updateModel = OtherUserModel(
      id: userId,
      name: nameController.text.trim().isNotEmpty ? nameController.text.trim() : null,
      profileImage: userImage?.isNotEmpty == true ? userImage : null,
      phoneNumber: phoneNumberController.text.trim().isNotEmpty ? phoneNumberController.text.trim() : null,
      address: addressController.text.trim().isNotEmpty ? addressController.text.trim() : null,
      parentId: state.user?.parentId,
      
      // ✅ Permissions
      tfaEnabled: state.user?.tfaEnabled,
      allowDeviceCreation: state.user?.allowDeviceCreation,
      allowUserCreation: state.user?.allowUserCreation,
      allowPlantCreation: state.user?.allowPlantCreation,
    );

    AppLogger.success('Updating user with ALL fields: ${updateModel.toJson()}');

    final response = await otherUserRepository.otherUserUpdate(updateModel: updateModel);
    response.fold(
      (error) {
        developer.log('Error updating user: $error', name: 'UpdateUserCubit');
        showCustomSnackbar(context: context, message: error, type: SnackbarType.error);
        emit(state.copyWith(isUpdateLoading: false));
      },
      (result) async {
        showCustomSnackbar(context: context, message: StringKeys.updatedSuccess, type: SnackbarType.success);
        emit(state.copyWith(isUpdateLoading: false));
        // Optionally refresh data after successful update
        // fetchUserById(showLoading: false);
        AppNavigation.pop();
      },
    );
  }

  void setActiveStatus(bool value) {
    emit(state.copyWith(
      user: state.user?.copyWith(isActive: value),
    ));
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    addressController.dispose();
    roleController.dispose();
    underRoleController.dispose();
    underNameController.dispose();
    uploadImageCubit.close();
    return super.close();
  }
}