import 'package:elios_app/core/styles/app_styles.dart';

import '../../../../../core/styles/theme/app_color.dart';
import '../../../../../core/translation/string_keys.dart';
import '../../../../../core/widgets/elios_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/elios_button.dart';
import '../../../../logic/edit_user_management/edit_user_cubit.dart';
import '../../../../logic/edit_user_management/edit_user_state.dart';

class AccessPermissionTabWeb extends StatefulWidget {
  const AccessPermissionTabWeb({super.key});

  @override
  State<AccessPermissionTabWeb> createState() => _AccessPermissionTabWebState();
}

class _AccessPermissionTabWebState extends State<AccessPermissionTabWeb> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UpdateUserCubit, UpdateUserState>(
      builder: (context, state) {
        final cubit = context.read<UpdateUserCubit>();
        final allowDeviceCreation = state.user?.allowDeviceCreation ?? false;
        final allowUserCreation = state.user?.allowUserCreation ?? false;
        final allowPlantCreation = state.user?.allowPlantCreation ?? false;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),
              _buildPermissionItem(
                title: StringKeys.allowManageDevice,
                value: allowDeviceCreation,
                onChanged: (bool newValue) {
                  cubit.updatePermissions(allowDeviceCreation: newValue);
                },
              ),
              const SizedBox(height: 25),
              _buildPermissionItem(
                title: StringKeys.allowManageUser,
                value: allowUserCreation,
                onChanged: (bool newValue) {
                  cubit.updatePermissions(allowUserCreation: newValue);
                },
              ),
              const SizedBox(height: 25),
              _buildPermissionItem(
                title: StringKeys.allowManagePlant,
                value: allowPlantCreation,
                onChanged: (bool newValue) {
                  cubit.updatePermissions(allowPlantCreation: newValue);
                },
              ),
              const SizedBox(height: 40),
              EliosButton(
                width: 420,
                title: StringKeys.updateText,
                backgroundColor: AppColors.primary,
                isLoading: state.isUpdateLoading,
                onTap: () => cubit.onUpdateUser(context),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPermissionItem({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            title,
            style: AppStyles.body(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 15),
        EliosSwitch(value: value, onChanged: onChanged),
      ],
    );
  }
}
