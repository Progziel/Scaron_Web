
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_switch.dart' show EliosSwitch;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/settings/settings_cubit.dart';
import 'package:elios_app/presentation/logic/settings/settings_state.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';

class AccessPermission extends StatefulWidget {
  const AccessPermission({super.key});

  @override
  State<AccessPermission> createState() => _AccessPermissionState();
}

class _AccessPermissionState extends State<AccessPermission>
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
      child: _buildAccessPermissionContent(state),
    );
  }

  Widget _buildDesktopLayout(SettingsState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: _buildAccessPermissionContent(state),
    );
  }

  Widget _buildAccessPermissionContent(SettingsState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 20,
        ),
        _buildrowSection(),
      ],
    );
  }

  Widget _buildrowSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: const Text(
                StringKeys.allowsubadmintext,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            EliosSwitch(
              value: true,
              onChanged: (value) {},
            ),
          ],
        ),
        SizedBox(
          height: 20,
        ),
        Row(
          children: [
            Expanded(
              child: const Text(
                StringKeys.allowsubadmintext,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            EliosSwitch(
              value: true,
              onChanged: (value) {},
            ),
          ],
        ),
        SizedBox(
          height: 20,
        ),
        Row(
          children: [
            Expanded(
              child: const Text(
                'Allows Sub Admin to add/edit users or devices',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            EliosSwitch(
              value: true,
              onChanged: (value) {},
            ),
          ],
        ),
        const SizedBox(height: 60),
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
}
