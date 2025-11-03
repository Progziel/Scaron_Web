import 'package:elios_app/core/translation/string_keys.dart' show StringKeys;
import 'package:elios_app/core/widgets/elios_switch.dart';
import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart';
import 'package:elios_app/presentation/logic/listing/device_management_state.dart'
    show DeviceManagementState;
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart'
    show SettingsTextField;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;

class FeatureSettingForm extends StatelessWidget {
  const  FeatureSettingForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
      builder: (context, state) {
        final isFaultRideThroughEnabled =
            state.configuration?['featureEnable'] == 'true' ||
                state.configuration?['featureEnable'] == true;

        final isIslandDetectionEnabled =
            state.configuration?['islanddetection'] == 'true' ||
                state.configuration?['islanddetection'] == true;

        final isTerminalResistorEnabled =
            state.configuration?['terminalresistor'] == 'true' ||
                state.configuration?['terminalresistor'] == true;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              StringKeys.featureSetting,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            // HVRT + LVRT
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.hvrtTriggeringThreshold,
                    value: state.configuration?['hvrtriggeringthreshold(V)'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('hvrtriggeringthreshold(V)', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.lvrtTriggeringThreshold,
                    value: state.configuration?['lvrttriggeringthreshold(V)'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('lvrttriggeringthreshold(V)', newValue);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Derated Power + Insulation Impedance
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.deratedPower,
                    value: state.configuration?['deratedpower'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('deratedpower', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.insulationImpedance,
                    value: state.configuration?['insulationimpedance'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('insulationimpedance', newValue);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Leakage Current + Moving Average
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.leakageCurrentPoint,
                    value: state.configuration?['leakagecurrentpoint'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('leakagecurrentpoint', newValue);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.movingAverageVoltageLimit,
                    value: state.configuration?['movingaveragevoltage'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('movingaveragevoltage', newValue);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Switches
            Container(
              height: 48,
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      StringKeys.faultRideThrough,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  EliosSwitch(
                    value: isFaultRideThroughEnabled,
                    onChanged: (value) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('featureEnable', value.toString());
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            Container(
              height: 48,
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      StringKeys.islandDetection,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  EliosSwitch(
                    value: isIslandDetectionEnabled,
                    onChanged: (value) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('islanddetection', value.toString());
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            Container(
              height: 48,
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      StringKeys.terminalResistor,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  EliosSwitch(
                    value: isTerminalResistorEnabled,
                    onChanged: (value) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('terminalresistor', value.toString());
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
