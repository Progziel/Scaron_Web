import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart';
import 'package:elios_app/presentation/logic/listing/device_management_state.dart'
    show DeviceManagementState;
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InverterBatterySettingForm extends StatelessWidget {
  const InverterBatterySettingForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
      builder: (context, state) {
        final batteryType =
            state.configuration?['batteryType'] ?? StringKeys.noBattery;
        final showFields = batteryType != StringKeys.noBattery; 

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              StringKeys.batterySettingTitle, 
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        StringKeys.batteryTypeLabel, 
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        height: 45,
                        child: EliosDropdown<String>(
                          items: const [
                            StringKeys.lithiumBattery,
                            StringKeys.leadAcidBattery,
                            StringKeys.noBattery,
                          ],
                          onItemSelected: (value) {
                            context
                                .read<DeviceManagementCubit>()
                                .updateConfiguration('batteryType', value);
                          },
                          getLabel: (item) => item,
                          selectedItem:
                              state.configuration?['batteryType'] ?? '',
                          hintText: StringKeys.batteryTypeHint, 
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                if (showFields)
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.batteryCapacityLabel, 
                      value: state.configuration?['batteryCapacity'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('batteryCapacity', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            if (showFields)
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.floatVLabel, 
                      value: state.configuration?['floatV'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('floatV', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.absorptionLabel, 
                      value: state.configuration?['absorption'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('absorption', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 16),
            if (showFields)
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.equalizationVLabel, 
                      value: state.configuration?['equalizationV'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('equalizationV', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.equalizationCycleLabel, 
                      value: state.configuration?['equalizationCycle'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration(
                                'equalizationCycle', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 16),
            if (showFields)
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.equalizationOperatingTimeLabel, 
                      value: state.configuration?['equalizationOperatingTime'] ??
                          '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration(
                                'equalizationOperatingTime', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.batteryEmptyVLabel, 
                      value: state.configuration?['batteryEmptyV'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('batteryEmptyV', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 16),
            if (showFields)
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.batteryResistanceLabel, 
                      value: state.configuration?['batteryResistance'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration(
                                'batteryResistance', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.battChargeEfficiencyLabel, 
                      value:
                          state.configuration?['battChargeEfficiency'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration(
                                'battChargeEfficiency', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 16),
            if (showFields)
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.tempcoLabel, 
                      value: state.configuration?['tempco'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('tempco', newValue);
                      },
                      suffixText: batteryType == StringKeys.lithiumBattery
                          ? '%'
                          : 'V',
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
