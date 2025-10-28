
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart';
import 'package:elios_app/presentation/logic/listing/device_management_state.dart'
    show DeviceManagementState;
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;

class GridSettingsForm extends StatelessWidget {
  const GridSettingsForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              StringKeys.gridSettingsTitle,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.standardCode,
                    value: state.configuration!['standardcode'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('standardcode', newValue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.firstConnectDelay,
                    value: state.configuration!['firstconnectdelay'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('firstconnectdelay', newValue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.reconnectDelay,
                    value: state.configuration!['reconnectdelaytime'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('reconnectdelaytime', newValue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.firstConnectPower,
                    value: state.configuration!['firstconnectpower'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('firstconnectpower', newValue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.reconnectPower,
                    value: state.configuration!['reconnectpower'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('reconnectpower', newValue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.frequencyHighLevel1,
                    value: state.configuration!['frequencyhigh'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('frequencyhigh', newValue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.frequencyLowLevel1,
                    value: state.configuration!['frequencylowlevel'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('frequencylowlevel', newValue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.voltageHighLevel1,
                    value: state.configuration!['voltagehighloss'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('voltagehighloss', newValue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.voltageLowLevel1,
                    value: state.configuration!['voltagelowlosslevel'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('voltagelowlosslevel', newValue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.frequencyHighTime1,
                    value: state.configuration!['frequencyhighlosstime'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('frequencyhighlosstime', newValue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.frequencyLowTime1,
                    value: state.configuration!['frequencylowlosstime'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('frequencylowlosstime', newValue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.voltageHighTime1,
                    value: state.configuration!['voltagehighlosstime'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('voltagehighlosstime', newValue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.voltageLowTime1,
                    value: state.configuration!['voltagelowlosstime'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('voltagelowlosstime', newValue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.frequencyHighLevel2,
                    value: state.configuration!['frequencyhighlowlevel'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('frequencyhighlowlevel', newValue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.frequencyLowLevel2,
                    value: state.configuration!['frequencylowlevel2'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('frequencylowlevel2', newValue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.voltageHighLevel2,
                    value: state.configuration!['voltagehighlosslevel'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('voltagehighlosslevel', newValue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.voltageLowLevel2,
                    value: state.configuration!['voltagelowlosslevel2'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('voltagelowlosslevel2', newValue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.frequencyHighTime2,
                    value: state.configuration!['frequencyhighlosstime2'] ?? '',
                    onChanged: (newValue) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('frequencyhighlosstime2', newValue),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
