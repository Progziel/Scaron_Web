import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/core/widgets/elios_switch.dart';
import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart';
import 'package:elios_app/presentation/logic/listing/device_management_state.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class GENPortForm extends StatelessWidget {
  const GENPortForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
      builder: (context, state) {
        final config = state.configuration ?? {};
        final isGenPeakShavingEnabled =
            config['genPeakShavingFunction'] == 'true' || config['genPeakShavingFunction'] == true;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              StringKeys.genPort,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            /// Row 1
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.maxInputPowerFromGenerator,
                    value: config['maxInputPowerFromGenerator'] ?? '',
                    onChanged: (val) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('maxInputPowerFromGenerator', val),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.maxGenChargePower,
                    value: config['maxGenChargePower'] ?? '',
                    onChanged: (val) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('maxGenChargePower', val),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            /// Row 2
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.generatorStartSOC,
                    value: config['generatorStartSOC'] ?? '',
                    onChanged: (val) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('generatorStartSOC', val),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.generatorEndSOC,
                    value: config['generatorEndSOC'] ?? '',
                    onChanged: (val) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('generatorEndSOC', val),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            /// Row 3
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.generatorMaxRuntime,
                    value: config['generatorMaxRuntime'] ?? '',
                    onChanged: (val) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('generatorMaxRuntime', val),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.generatorDownTime,
                    value: config['generatorDownTime'] ?? '',
                    onChanged: (val) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('generatorDownTime', val),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            /// Row 4
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.runCycle,
                    value: config['runCycle'] ?? '',
                    onChanged: (val) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('runCycle', val),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.dryForce,
                    value: config['dryForce'] ?? '',
                    onChanged: (val) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('dryForce', val),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            /// Row 5 - Fuel Type Dropdown
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  StringKeys.fuelType,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 48,
                  child: EliosDropdown<String>(
                    width: double.infinity,
                    items: const [
                      StringKeys.diesel,
                      StringKeys.naturalGas,
                      StringKeys.lpg,
                    ],
                    selectedItem: config['fuelType'],
                    onItemSelected: (val) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('fuelType', val);
                    },
                    getLabel: (item) => item,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            /// Switch row
            Container(
              height: 48,
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      StringKeys.genPeakShavingFunction,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  EliosSwitch(
                    value: isGenPeakShavingEnabled,
                    onChanged: (val) => context
                        .read<DeviceManagementCubit>()
                        .updateConfiguration('genPeakShavingFunction', val.toString()),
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
