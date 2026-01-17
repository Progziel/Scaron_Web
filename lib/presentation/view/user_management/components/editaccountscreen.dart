import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart' show CustomButton;
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/settings/settings_cubit.dart';
import 'package:elios_app/presentation/logic/settings/settings_state.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:flutter/services.dart';

class EditAccountScreen extends StatefulWidget {
  const EditAccountScreen({super.key});

  @override
  State<EditAccountScreen> createState() => _EditAccountScreenState();
}

class _EditAccountScreenState extends State<EditAccountScreen>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final cubit = context.read<SettingsCubit>();

        if (state.isLoading && state.user.id == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Scaffold(
          body: EliosResponsiveness(
            mobile: _buildMobileLayout(state, cubit),
            desktop: _buildDesktopLayout(state, cubit),
          ),
        );
      },
    );
  }

  Widget _buildMobileLayout(SettingsState state, SettingsCubit cubit) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: _buildEditAccountTab(state, cubit),
    );
  }

  Widget _buildDesktopLayout(SettingsState state, SettingsCubit cubit) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: _buildEditAccountTab(state, cubit),
    );
  }

  Widget _buildEditAccountTab(SettingsState state, SettingsCubit cubit) {
    // Get role values from backend
    final userRole =
        state.user.role != null ? userRoleToString(state.user.role!) : null;
    final assignedUnderRole = state.user.underRole != null
        ? userRoleToString(state.user.underRole!)
        : null;
    final assignedUnderName = state.user.underName;
    final status = state.user.isActive == true ? 'Active' : 'Inactive';

    // All available roles for dropdowns
    final allRoles = UserRole.values
        .where((role) => role != UserRole.all)
        .map((role) => userRoleToString(role))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Profile Picture Section
        const SizedBox(height: 24),
        Center(
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey.shade300,
                child: const Icon(
                  Icons.person,
                  size: 60,
                  color: Colors.white,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.orange,
                  child: const Icon(
                    Icons.edit,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 32),

        // Form Fields
        EliosResponsiveness(
          mobile: _buildMobileForm(cubit, userRole, assignedUnderRole,
              assignedUnderName, status, allRoles),
          desktop: _buildDesktopForm(cubit, userRole, assignedUnderRole,
              assignedUnderName, status, allRoles),
        ),

        const SizedBox(height: 32),
        CustomButton(
          width: 160,
          height: 50,
          title: "Update",
          backgroundColor: AppColors.primary,
          textColor: AppColors.white,
          borderRadius: 10,
          isLoading: state.isUpdateLoading,
          onTap: () => cubit.onUpdateUser(context),
        ),
      ],
    );
  }

  Widget _buildMobileForm(
    SettingsCubit cubit,
    String? userRole,
    String? assignedUnderRole,
    String? assignedUnderName,
    String status,
    List<String> allRoles,
  ) {
    return Column(
      children: [
        SettingsTextField(
          controller: cubit.nameController,
          label: 'Full name',
          onChanged: (p2) {},
        ),
        const SizedBox(height: 16),
        SettingsTextField(
          onChanged: (p0) {},
          controller: cubit.emailController,
          label: 'Email',
          keyboardType: TextInputType.emailAddress,
          readOnly: true,
        ),
        const SizedBox(height: 16),
        SettingsTextField(
          onChanged: (po) {},
          controller: cubit.phoneNumberController,
          label: 'Phone Number',
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
            LengthLimitingTextInputFormatter(16),
          ],
        ),
        const SizedBox(height: 16),
        _buildReadOnlyTextField('User Role', cubit.roleController),
        const SizedBox(height: 16),
        _buildReadOnlyTextField(
            'Assigned Under Role', cubit.underRoleController),
        const SizedBox(height: 16),
        _buildReadOnlyTextField(
            'Assigned Under Name', cubit.underNameController),
        const SizedBox(height: 16),
        _buildStatusToggle(status),
      ],
    );
  }

  Widget _buildDesktopForm(
    SettingsCubit cubit,
    String? userRole,
    String? assignedUnderRole,
    String? assignedUnderName,
    String status,
    List<String> allRoles,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: SettingsTextField(
                controller: cubit.nameController,
                label: 'Full name',
                onChanged: (p0) => {},
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SettingsTextField(
                controller: cubit.emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
                onChanged: (p0) {},
                readOnly: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: SettingsTextField(
                controller: cubit.phoneNumberController,
                label: 'Phone Number',
                keyboardType: TextInputType.phone,
                onChanged: (p3) {},
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
                  LengthLimitingTextInputFormatter(16),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildReadOnlyTextField('User Role', cubit.roleController),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildReadOnlyTextField(
                  'Assigned Under Role', cubit.underRoleController),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildReadOnlyTextField(
                  'Assigned Under Name', cubit.underNameController),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildStatusToggle(status),
            ),
            const Expanded(child: SizedBox()), // Empty space to maintain layout
          ],
        ),
      ],
    );
  }

  Widget _buildReadOnlyTextField(
      String label, TextEditingController controller) {
    return SettingsTextField(
      controller: controller,
      label: label,
      readOnly: true,
      onChanged: (value) {},
    );
  }

  Widget _buildStatusToggle(String status) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                'Status',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.79),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    state.user.isActive == true ? 'Active' : 'Inactive',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                  Switch(
                    value: state.user.isActive ?? true,
                    onChanged: (value) {
                      // Status toggle can be implemented if needed
                    },
                    activeColor: AppColors.primary,
                    activeTrackColor: AppColors.primary.withOpacity(0.5),
                    inactiveThumbColor: Colors.grey,
                    inactiveTrackColor: Colors.grey[300],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
