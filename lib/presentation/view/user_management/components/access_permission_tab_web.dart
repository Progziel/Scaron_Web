import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/widgets/elios_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/elios_button.dart';
import '../../../logic/edit_user_management/edit_user_cubit.dart';
import '../../../logic/edit_user_management/edit_user_state.dart';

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
        print('[BlocBuilder] Rebuilt! Device:  [36m${state.user?.allowDeviceCreation} [0m, User:  [36m${state.user?.allowUserCreation} [0m, Plant:  [36m${state.user?.allowPlantCreation} [0m');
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
                title: 'Allow Device Creation',
                value: allowDeviceCreation,
                onChanged: (value) {
                  cubit.updatePermissions(allowDeviceCreation: value);
                },
              ),
              const SizedBox(height: 25),
              _buildPermissionItem(
                title: 'Allow User Creation',
                value: allowUserCreation,
                onChanged: (value) {
                  cubit.updatePermissions(allowUserCreation: value);
                },
              ),
              const SizedBox(height: 25),
              _buildPermissionItem(
                title: 'Allow Plant Creation',
                value: allowPlantCreation,
                onChanged: (value) {
                  cubit.updatePermissions(allowPlantCreation: value);
                },
              ),
             
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: EliosButton(
                  title: StringKeys.updateText,
                  backgroundColor: AppColors.primary,
                  isLoading: state.isUpdateLoading,
                  onTap: () => cubit.onUpdateUser(context),
                ),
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
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.darkGrey,
              height: 1.3,
            ),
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
