import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart' show CustomButton;
import 'package:elios_app/core/widgets/elios_switch.dart' show EliosSwitch;
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/settings/settings_cubit.dart';
import 'package:elios_app/presentation/logic/settings/settings_state.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen>
    with SingleTickerProviderStateMixin {
  bool _twoFactorEnabled = false;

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
      child: _buildSecurityContent(state),
    );
  }

  Widget _buildDesktopLayout(SettingsState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: _buildSecurityContent(state),
    );
  }

  Widget _buildSecurityContent(SettingsState state) {
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmPasswordController =
        TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),

        // Two-factor Authentication Section
        _buildTwoFactorSection(),

        const SizedBox(height: 32),

        // Change Password Section
        _buildChangePasswordSection(
            newPasswordController, confirmPasswordController),
      ],
    );
  }

  Widget _buildTwoFactorSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          StringKeys.twoFactorAutentication,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              EliosSwitch(
                value: _twoFactorEnabled,
                onChanged: (value) {
                  setState(() {
                    _twoFactorEnabled = value;
                  });
                },
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  StringKeys.profilecustomText,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Divider(color: Colors.grey.shade300),
      ],
    );
  }

  Widget _buildChangePasswordSection(
    TextEditingController newPasswordController,
    TextEditingController confirmPasswordController,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          StringKeys.changePasswordText,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 24),
        EliosResponsiveness(
          mobile: _buildMobilePasswordForm(
              newPasswordController, confirmPasswordController),
          desktop: _buildDesktopPasswordForm(
              newPasswordController, confirmPasswordController),
        ),
        const SizedBox(height: 24),
        CustomButton(
          width: 160,
          height: 50,
          title: StringKeys.updateText,
          backgroundColor: AppColors.primary,
          textColor: AppColors.white,
          borderRadius: 10,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildMobilePasswordForm(
    TextEditingController newPasswordController,
    TextEditingController confirmPasswordController,
  ) {
    return Column(
      children: [
        _buildPasswordField(
          controller: newPasswordController,
          label: StringKeys.newPasswordText,
        ),
        const SizedBox(height: 16),
        _buildPasswordField(
          controller: confirmPasswordController,
          label: 'Confirm Password',
        ),
      ],
    );
  }

  Widget _buildDesktopPasswordForm(
    TextEditingController newPasswordController,
    TextEditingController confirmPasswordController,
  ) {
    return Row(
      children: [
        Expanded(
          child: _buildPasswordField(
            controller: newPasswordController,
            label: StringKeys.newPasswordText,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildPasswordField(
            controller: newPasswordController,
            label: StringKeys.newPasswordText,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsTextField(
          onChanged: (po) {},
          label: label,
        )
      ],
    );
  }
}
