import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart' show CustomButton;
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/settings/settings_cubit.dart';
import 'package:elios_app/presentation/logic/settings/settings_state.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';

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
        return Scaffold(
          body: EliosResponsiveness(
            mobile: _buildMobileLayout(state),
            desktop: _buildDesktopLayout(state),
          ),
        );
      },
    );
  }

  Widget _buildMobileLayout(SettingsState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: _buildEditAccountTab(state),
    );
  }

  Widget _buildDesktopLayout(SettingsState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: _buildEditAccountTab(state),
    );
  }

  Widget _buildEditAccountTab(SettingsState state) {
    // final cubit = context.read<SettingsCubit>();
    final fullNameController =
        TextEditingController(text: state.user.name ?? 'Umair Raza');
    final emailController =
        TextEditingController(text: state.user.email ?? 'adeel@elios.com');
    final phoneController = TextEditingController(text: '+1 123 456 789');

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
          mobile: _buildMobileForm(
              fullNameController, emailController, phoneController),
          desktop: _buildDesktopForm(
              fullNameController, emailController, phoneController),
        ),

        const SizedBox(height: 32),
        CustomButton(
          width: 160,
          height: 50,
          title: "Update",
          backgroundColor: AppColors.primary,
          textColor: AppColors.white,
          borderRadius: 10,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildMobileForm(
    TextEditingController fullNameController,
    TextEditingController emailController,
    TextEditingController phoneController,
  ) {
    return Column(
      children: [
        SettingsTextField(
          controller: fullNameController,
          label: 'Full name',
          onChanged: (p2) {},
        ),
        const SizedBox(height: 16),
        SettingsTextField(
          onChanged: (p0) {},
          controller: emailController,
          label: 'Email',
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 16),
        SettingsTextField(
          onChanged: (po) {},
          controller: phoneController,
          label: 'Phone Number',
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 16),
        _buildDropdownField(
            'User Role', 'End User', ['End User', 'Admin', 'Manager']),
        const SizedBox(height: 16),
        _buildDropdownField(
            'Assign Role', 'Admin', ['Admin', 'User', 'Moderator']),
        const SizedBox(height: 16),
        _buildDropdownField('Assign User', 'Jack Daniels',
            ['Jack Daniels', 'John Doe', 'Jane Smith']),
        const SizedBox(height: 16),
        _buildDropdownField(
            'Status', 'Active', ['Active', 'Inactive', 'Pending']),
      ],
    );
  }

  Widget _buildDesktopForm(
    TextEditingController fullNameController,
    TextEditingController emailController,
    TextEditingController phoneController,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: SettingsTextField(
                controller: fullNameController,
                label: 'Full name',
                onChanged: (p0) => {},
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SettingsTextField(
                controller: emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
                onChanged: (p0) {},
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: SettingsTextField(
                controller: phoneController,
                label: 'Phone Number',
                keyboardType: TextInputType.phone,
                onChanged: (p3) {},
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildDropdownField(
                  'User Role', 'End User', ['End User', 'Admin', 'Manager']),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildDropdownField(
                  'Assign Role', 'Admin', ['Admin', 'User', 'Moderator']),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildDropdownField('Assign User', 'Jack Daniels',
                  ['Jack Daniels', 'John Doe', 'Jane Smith']),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildDropdownField(
                  'Status', 'Active', ['Active', 'Inactive', 'Pending']),
            ),
            const Expanded(child: SizedBox()), // Empty space to maintain layout
          ],
        ),
      ],
    );
  }

  Widget _buildDropdownField(
      String label, String? selectedValue, List<String> items) {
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
        EliosDropdown<String>(
          height: 50,
          items: items,
          selectedItem: selectedValue,
          onItemSelected: (item) {
            // Handle dropdown change
          },
          getLabel: (label) => label,
        ),
      ],
    );
  }
}
