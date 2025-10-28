import 'package:elios_app/presentation/view/settings/components/profile_settings/components/profiledata.dart';

import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/settings/settings_cubit.dart';
import '../../../../logic/settings/settings_state.dart';

class ProfileSettings extends StatelessWidget {
  const ProfileSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final cubit = context.read<SettingsCubit>();

        return Scaffold(
          backgroundColor: Colors.grey[50],
          body: Column(
            children: [
              Expanded(
                child: ProfileData(state: state, cubit: cubit),
              ),
            ],
          ),
        );
      },
    );
  }
}
