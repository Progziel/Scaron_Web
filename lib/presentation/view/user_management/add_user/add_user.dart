import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_cubit.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_state.dart';
import 'package:elios_app/presentation/logic/users_management/add_user/add_user_cubit.dart';
import 'package:elios_app/presentation/logic/users_management/add_user/add_user_state.dart';
import 'package:elios_app/core/widgets/media_widgets/upload_profile_widget.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_suggestions_field.dart';
import 'package:elios_app/data/models/plant_model/plant_user_list_model.dart';

import '../../../../core/widgets/text_field_widget.dart';

class AddUserPage extends StatelessWidget {
  const AddUserPage({super.key, this.fromAddPlant = false});

  final bool fromAddPlant;

  // Helper method to get available roles based on current user's role
  List<String> _getAvailableRoles(UserRole? currentRole) {
    if (currentRole == null) return [];

    switch (currentRole) {
      case UserRole.admin:
      case UserRole.subAdmin:
        return ["Sub Admin", "Distributor", "Installer", "Customer"];
      case UserRole.distributor:
        return ["Installer", "Customer"];
      case UserRole.installer:
        return ["Customer"];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    // ✅ CHECK PERMISSION FROM LOCALSTORAGE
    final bool allowUserCreation =
        localStorage.getUser()?.allowUserCreation ?? false;

    // If no permission, show error and pop back
    if (!allowUserCreation) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showCustomSnackbar(
          context: context,
          message: 'You do not have permission to create users.',
          type: SnackbarType.error,
        );
        Navigator.of(context).pop();
      });
      return Scaffold(
        appBar: AppBar(title: const Text('Add User')),
        body: const Center(child: AppIndicator()),
      );
    }

    // Get current user and their role
    final currentUser = localStorage.getUser();
    final currentRole = currentUser?.role;

    // Get available roles based on current user's role
    List<String> userRoleItems = _getAvailableRoles(currentRole);

    // If coming from add plant, restrict to only Customer
    if (fromAddPlant) {
      userRoleItems =
          userRoleItems.where((role) => role == 'Customer').toList();
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider<AddUserCubit>(
          create: (context) {
            final cubit = AddUserCubit();
            // Set fromAddPlant flag and initialize with Customer role if coming from add plant
            cubit.setFromAddPlant(fromAddPlant);
            if (fromAddPlant) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                cubit.initializeForAddPlant();
              });
            }
            return cubit;
          },
        ),
        BlocProvider<UploadImageCubit>(
          create: (context) => UploadImageCubit(),
        ),
      ],
      child: EliosResponsiveness(
        mobile: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16.0),
            child: BlocBuilder<AddUserCubit, AddUserState>(
              builder: (context, state) {
                final cubit = context.read<AddUserCubit>();

                // Compute effective selected items
                final String? effectiveUserRole =
                    state.selectedUserRole != null &&
                            userRoleItems.contains(state.selectedUserRole!)
                        ? state.selectedUserRole
                        : null;

                final String? effectiveAssignUnderRole =
                    state.selectedAssignUnderRole != null &&
                            state.availableAssignUnderRoles.contains(
                              state.selectedAssignUnderRole!,
                            )
                        ? state.selectedAssignUnderRole
                        : null;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset(AppImages.assignusericon),
                        const SizedBox(width: 4),
                        const Text(
                          'Add New User',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: UploadProfileWidget(
                        onTap: () =>
                            context.read<UploadImageCubit>().showImagePicker(
                                  context: context,
                                  uploadType: UploadType.profile,
                                  onImagePicked: () {
                                    // Handled inside UploadImageCubit
                                  },
                                ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SettingsTextField(
                      maxLength: 30,
                      label: 'Name',
                      onChanged: cubit.updateFullName,
                      keyboardType: TextInputType.name,
                    ),
                    const SizedBox(height: 16),
                    Column(
                      children: [
                        SettingsTextField(
                          label: 'Email',
                          onChanged: cubit.updateEmail,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SpaceH16()
                      ],
                    ),
                    const SizedBox(height: 16),
                    SettingsTextField(
                      label: 'Phone (min 10 digits)',
                      onChanged: cubit.updatePhone,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
                        LengthLimitingTextInputFormatter(16),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Show user role dropdown only if there are available roles
                    if (userRoleItems.isNotEmpty)
                      IgnorePointer(
                        ignoring: fromAddPlant,
                        child: Opacity(
                          opacity: fromAddPlant ? 0.6 : 1.0,
                          child: EliosDropdown<String>(
                            items: userRoleItems,
                            selectedItem: effectiveUserRole,
                            onItemSelected: fromAddPlant
                                ? (_) {} // No-op when coming from add plant
                                : (item) {
                                    if (item != null) {
                                      cubit.updateUserRole(item);
                                    }
                                  },
                            getLabel: (label) => label,
                            labelText: 'User Role',
                          ),
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'You do not have permission to add users',
                          style: TextStyle(color: AppColors.errors),
                        ),
                      ),
                    const SizedBox(height: 16),
                    // Assign Under Role Dropdown
                    if (state.selectedUserRole != null &&
                        state.availableAssignUnderRoles.isNotEmpty)
                      EliosDropdown<String>(
                        key: ValueKey('assign_role_${state.selectedUserRole}'),
                        items: state.availableAssignUnderRoles,
                        selectedItem: effectiveAssignUnderRole,
                        onItemSelected: (item) {
                          if (item != null) {
                            cubit.updateAssignUnderRole(item);
                          }
                        },
                        getLabel: (label) => label,
                        labelText: 'Assign Under Role',
                      ),
                    const SizedBox(height: 16),
                    // Assign Under Name Searchable Field (from API)
                    if (state.selectedAssignUnderRole != null &&
                        !state.isLoading &&
                        state.availableAssignUnderNames.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              'Assign Under Name',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          EliosSuggestionsField<PlantListModel>(
                            key: ValueKey(
                                'assign_name_${state.selectedAssignUnderRole}'),
                            hintText: 'Search and select user...',
                            preFilledValue: state.selectedAssignUnderName,
                            onChanged: (query) async {
                              // Filter users based on search query
                              final queryLower = query.toLowerCase();
                              return state.availableAssignUnderNames
                                  .where((user) {
                                final name =
                                    (user.fullName ?? '').toLowerCase();
                                final email = (user.email ?? '').toLowerCase();
                                return name.contains(queryLower) ||
                                    email.contains(queryLower);
                              }).toList();
                            },
                            onItemSelected: (user) {
                              cubit.updateAssignUnderName(
                                user.id ?? '',
                                user.fullName ?? '',
                              );
                            },
                            getLabel: (user) => user.fullName ?? '',
                            getTitle: (user) => user.fullName ?? '',
                            getSubTitle: (user) => user.email ?? '',
                            showSelectedOnField: true,
                            decoration: InputDecoration(
                              hintText: 'Search and select user...',
                              hintStyle: TextStyle(color: Colors.grey[400]),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide:
                                    BorderSide(color: Colors.grey[300]!),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide:
                                    BorderSide(color: Colors.grey[300]!),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide:
                                    const BorderSide(color: Colors.orange),
                              ),
                              filled: true,
                              fillColor: Colors.grey[50],
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 16),
                    // Show error message if API fails
                    if (state.selectedAssignUnderRole != null &&
                        !state.isLoading &&
                        state.errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          state.errorMessage!,
                          style: TextStyle(color: AppColors.errors),
                        ),
                      ),
                    const SizedBox(height: 16),
                    TextFieldWidget(
                      labelText: 'Password',
                      onChanged: cubit.updatePassword,
                      keyboardType: TextInputType.visiblePassword,
                      isPasswordField: true,
                    ),
                    const SizedBox(height: 16),
                    TextFieldWidget(
                      labelText: 'Confirm Password',
                      onChanged: cubit.updateConfirmPassword,
                      keyboardType: TextInputType.visiblePassword,
                      isPasswordField: true,
                    ),
                    const SizedBox(height: 24),
                    // Register Button
                    if (userRoleItems.isNotEmpty)
                      CustomButton(
                        width: 220,
                        title: "Create User",
                        onTap: () => cubit.onRegister(context),
                        isLoading: state.isLoading,
                        backgroundColor: AppColors.primary,
                      ),
                  ],
                );
              },
            ),
          ),
        ),
        desktop: EliosCommonCard(
          child: BlocBuilder<AddUserCubit, AddUserState>(
            builder: (context, state) {
              final cubit = context.read<AddUserCubit>();

              // Compute effective selected items
              final String? effectiveUserRole =
                  state.selectedUserRole != null &&
                          userRoleItems.contains(state.selectedUserRole!)
                      ? state.selectedUserRole
                      : null;

              final String? effectiveAssignUnderRole =
                  state.selectedAssignUnderRole != null &&
                          state.availableAssignUnderRoles.contains(
                            state.selectedAssignUnderRole!,
                          )
                      ? state.selectedAssignUnderRole
                      : null;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(AppImages.assignusericon),
                      const SizedBox(width: 4),
                      const Text(
                        'Add New User',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 16),
                  Center(
                    child: UploadProfileWidget(
                      onTap: () =>
                          context.read<UploadImageCubit>().showImagePicker(
                                context: context,
                                uploadType: UploadType.profile,
                                onImagePicked: () {
                                  // Handled inside UploadImageCubit
                                },
                              ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: SettingsTextField(
                          maxLength: 30,
                          label: 'Name',
                          onChanged: cubit.updateFullName,
                          keyboardType: TextInputType.name,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          children: [
                            SettingsTextField(
                              label: 'Email',
                              onChanged: cubit.updateEmail,
                              keyboardType: TextInputType.emailAddress,
                            ),
                            SpaceH16()
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: SettingsTextField(
                          label: 'Phone (min 10 digits)',
                          onChanged: cubit.updatePhone,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9+]')),
                            LengthLimitingTextInputFormatter(16),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildDropdownField(
                          'User Role',
                          effectiveUserRole,
                          userRoleItems,
                          fromAddPlant
                              ? null // Disable selection when coming from add plant
                              : (item) {
                                  if (item != null) {
                                    cubit.updateUserRole(item);
                                  }
                                },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Assign Under Role Dropdown
                  if (state.selectedUserRole != null &&
                      state.availableAssignUnderRoles.isNotEmpty)
                    Row(
                      children: [
                        Expanded(
                          child: _buildDropdownField(
                            'Assign Under Role',
                            effectiveAssignUnderRole,
                            state.availableAssignUnderRoles,
                            (item) {
                              if (item != null) {
                                cubit.updateAssignUnderRole(item);
                              }
                            },
                          ),
                        ),
                        // Only show Assign Under Name if role is selected and names are available
                        if (state.selectedAssignUnderRole != null &&
                            !state.isLoading &&
                            state.availableAssignUnderNames.isNotEmpty) ...[
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Assign Under Name',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                EliosSuggestionsField<PlantListModel>(
                                  key: ValueKey(
                                      'assign_name_desktop_${state.selectedAssignUnderRole}'),
                                  hintText: 'Search and select user...',
                                  preFilledValue: state.selectedAssignUnderName,
                                  onChanged: (query) async {
                                    // Filter users based on search query
                                    final queryLower = query.toLowerCase();
                                    return state.availableAssignUnderNames
                                        .where((user) {
                                      final name =
                                          (user.fullName ?? '').toLowerCase();
                                      final email =
                                          (user.email ?? '').toLowerCase();
                                      return name.contains(queryLower) ||
                                          email.contains(queryLower);
                                    }).toList();
                                  },
                                  onItemSelected: (user) {
                                    cubit.updateAssignUnderName(
                                      user.id ?? '',
                                      user.fullName ?? '',
                                    );
                                  },
                                  getLabel: (user) => user.fullName ?? '',
                                  getTitle: (user) => user.fullName ?? '',
                                  getSubTitle: (user) => user.email ?? '',
                                  showSelectedOnField: true,
                                  decoration: InputDecoration(
                                    hintText: 'Search and select user...',
                                    hintStyle:
                                        TextStyle(color: Colors.grey[400]),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide:
                                          BorderSide(color: Colors.grey[300]!),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide:
                                          BorderSide(color: Colors.grey[300]!),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: const BorderSide(
                                          color: Colors.orange),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFieldWidget(
                          labelText: 'Password',
                          hintText: 'Password',
                          onChanged: cubit.updatePassword,
                          keyboardType: TextInputType.visiblePassword,
                          isPasswordField: true,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFieldWidget(
                          labelText: 'Confirm Password',
                          hintText: 'Confirm Password',
                          onChanged: cubit.updateConfirmPassword,
                          keyboardType: TextInputType.visiblePassword,
                          isPasswordField: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Show error message if API fails
                  if (state.selectedAssignUnderRole != null &&
                      !state.isLoading &&
                      state.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        state.errorMessage!,
                        style: TextStyle(color: AppColors.errors),
                      ),
                    ),
                  const SizedBox(height: 16),
                  if (userRoleItems.isNotEmpty)
                    CustomButton(
                      width: 220,
                      title: "Create User",
                      onTap: () => cubit.onRegister(context),
                      backgroundColor: AppColors.primary,
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField(String label, String? selectedValue,
      List<String> items, Function(String?)? onChanged) {
    final bool isDisabled = onChanged == null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        IgnorePointer(
          ignoring: isDisabled,
          child: Opacity(
            opacity: isDisabled ? 0.6 : 1.0,
            child: EliosDropdown<String>(
              height: 50,
              items: items,
              selectedItem: selectedValue,
              onItemSelected:
                  onChanged ?? (_) {}, // No-op function when disabled
              getLabel: (label) => label,
            ),
          ),
        ),
      ],
    );
  }
}
