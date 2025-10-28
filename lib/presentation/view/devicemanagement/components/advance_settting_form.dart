import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_switch.dart';
import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart'
    show DeviceManagementCubit;
import 'package:elios_app/presentation/logic/listing/device_management_state.dart'
    show DeviceManagementState;
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;

class AdvanceSettingForm extends StatelessWidget {
  const AdvanceSettingForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
      builder: (context, state) {
        final isAFDFunctionEnabled =
            state.configuration?['afdFunction'] == 'true' ||
                state.configuration?['afdFunction'] == true;

        final isDRMFunctionEnabled =
            state.configuration?['drmFunction'] == 'true' ||
                state.configuration?['drmFunction'] == true;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              StringKeys.advanceSetting,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            // Power Control + Meter Location
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.powerControl,
                    value: state.configuration?['powerControl'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('powerControl', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.meterLocation,
                    value: state.configuration?['meterLocation'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('meterLocation', newValue);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Power Flow Direction + Max Feed In
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.powerFlowDirection,
                    value: state.configuration?['powerFlowDirection'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('powerFlowDirection', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.maxFeedInGridPower,
                    value: state.configuration?['maxFeedInGridPower'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('maxFeedInGridPower', newValue);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Power Derating Mode + Max Permit Consumption
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.powerDeratingControlMode,
                    value: state.configuration?['powerDeratingControlMode'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('powerDeratingControlMode', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.maxPermitConsumptionFromGrid,
                    value: state.configuration?['maxPermitConsumptionFromGrid'] ?? '',
                    onChanged: (newValue) {
                      context.read<DeviceManagementCubit>().updateConfiguration(
                          'maxPermitConsumptionFromGrid', newValue);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Reactive Power Settings
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.reactivePowerControlSettingTime,
                    value: state.configuration?['reactivePowerControlSettingTime'] ?? '',
                    onChanged: (newValue) {
                      context.read<DeviceManagementCubit>().updateConfiguration(
                          'reactivePowerControlSettingTime', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.reactivePowerControlMode,
                    value: state.configuration?['reactivePowerControlMode'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('reactivePowerControlMode', newValue);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Cosφ + AFD Intensity
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.cosPhi,
                    value: state.configuration?['cosPhi'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('cosPhi', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.afdIntensity,
                    value: state.configuration?['afdIntensity'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('afdIntensity', newValue);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // AFD Trigger + Instantaneous
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.afdTrigger,
                    value: state.configuration?['afdTrigger'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('afdTrigger', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.afdInstantaneousIntensity,
                    value: state.configuration?['afdInstantaneousIntensity'] ?? '',
                    onChanged: (newValue) {
                      context.read<DeviceManagementCubit>().updateConfiguration(
                          'afdInstantaneousIntensity', newValue);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // AFD Average + Hybrid Work Mode
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.afdAverageIntensity,
                    value: state.configuration?['afdAverageIntensity'] ?? '',
                    onChanged: (newValue) {
                      context.read<DeviceManagementCubit>().updateConfiguration(
                          'afdAverageIntensity', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.hybridWorkMode,
                    value: state.configuration?['hybridWorkMode'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('hybridWorkMode', newValue);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Grid Voltage Type + Dry Contact Function
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.gridVoltageType,
                    value: state.configuration?['gridVoltageType'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('gridVoltageType', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.dryContactFunction,
                    value: state.configuration?['dryContactFunction'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('dryContactFunction', newValue);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // AFD Function Switch
            Container(
              height: 48,
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      StringKeys.afdFunction,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  EliosSwitch(
                    value: isAFDFunctionEnabled,
                    onChanged: (value) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('afdFunction', value.toString());
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // DRM Function Switch
            Container(
              height: 48,
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      StringKeys.drmFunction,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  EliosSwitch(
                    value: isDRMFunctionEnabled,
                    onChanged: (value) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('drmFunction', value.toString());
                    },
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
