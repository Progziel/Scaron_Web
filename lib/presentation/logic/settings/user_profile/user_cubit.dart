import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/data/repositories/user_repository/user_repository.dart';
import 'package:elios_app/data/repositories/auth_repository/auth_repository.dart';
import 'package:elios_app/initializer.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_cubit.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/core/utils/utils.dart';
import '../../../../data/models/user_model/user_model.dart';
import 'user_state.dart';
import 'dart:developer' as developer;

class UserProfileCubit extends Cubit<UserProfileState> {
  final userRepository = sl<UserRepository>();
  final authRepository = sl<AuthRepository>();
  final UploadImageCubit uploadImageCubit;
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneNumberController;
  late TextEditingController addressController;

  UserProfileCubit({required this.uploadImageCubit})
      : super(UserProfileState.initial()) {
    _initializeControllers();
  }
  void init() {
    fetchUserById();
  }

  void _initializeControllers() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneNumberController = TextEditingController();
    addressController = TextEditingController();
    fetchUserById();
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
        developer.log('Error fetching user: $error', name: 'UserProfileCubit');
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (result) {
        nameController.text = result.name ?? '';
        emailController.text = result.email ?? '';
        phoneNumberController.text = result.phoneNumber ?? '';
        addressController.text = result.address ?? '';
        // uploadImageCubit.state.profileImageUrl = result.profileImage;

        developer.log('User fetched: ${result.toJson()}',
            name: 'UserProfileCubit');

        emit(
          state.copyWith(isLoading: false, user: result, errorMessage: null),
        );
      },
    );
  }

  void onUpdateUser(BuildContext context) async {
    final String? userImage = uploadImageCubit.state.profileImageUrl;

    emit(state.copyWith(isUpdateLoading: true));

    final userModel = UserModel(
      id: state.user?.id ?? localStorage.getUser()?.id,
      name: nameController.text,
      email: emailController.text,
      phoneNumber: phoneNumberController.text,
      address: addressController.text,
      profileImage: userImage,
      role: state.user?.role,
      isActive: state.user?.isActive ?? true,
      accessToken: state.user?.accessToken,
      refreshToken: state.user?.refreshToken,
      TFA_enabled: state.user?.TFA_enabled,
    );

    AppLogger.success('Updating User Model: ${userModel.toUpdateJson()}');

    final response = await userRepository.updateUser(userModel: userModel);
    response.fold(
      (error) {
        developer.log('Error updating user: $error', name: 'UserProfileCubit');
        showCustomSnackbar(
          context: context,
          message: error,
          type: SnackbarType.error,
        );
        emit(state.copyWith(isUpdateLoading: false));
      },
      (result) async {
        showCustomSnackbar(
          context: context,
          message: StringKeys.updatedSuccess,
          type: SnackbarType.success,
        );
        emit(state.copyWith(isUpdateLoading: false));
        AppLogger.info('$userImage');
        // await fetchUserById();
      },
    );
  }

  Future<void> deleteAccount(BuildContext context) async {
    emit(state.copyWith(isDeleteLoading: true));

    final response = await authRepository.deleteAccount();
    response.fold(
      (error) {
        showCustomSnackbar(
          context: context,
          message: error,
          type: SnackbarType.error,
        );
        emit(state.copyWith(isDeleteLoading: false));
      },
      (success) {
        showCustomSnackbar(
          context: context,
          message: StringKeys.deleteAccountSuccess,
          type: SnackbarType.success,
        );
        Initializer.logOut();
      },
    );
  }
}
