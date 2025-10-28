import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart' show EliosDropdown;
import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart'
    show DeviceManagementCubit;
import 'package:elios_app/presentation/logic/listing/device_management_state.dart'
    show DeviceManagementState;
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart'
    show SettingsTextField;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;


class InverterNetworkSettingForm extends StatelessWidget {
  const InverterNetworkSettingForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
      builder: (context, state) {
        final networkType = state.configuration?['networkType'] ?? 'Wifi';
        final isWifi = networkType == 'Wifi';

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              StringKeys.networkSetting,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            /// Network Type Dropdown
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringKeys.networkType,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        height: 45,
                        child: EliosDropdown<String>(
                          items: ['Wifi', 'Ethernet'],
                          onItemSelected: (value) {
                            context
                                .read<DeviceManagementCubit>()
                                .updateConfiguration('networkType', value);
                          },
                          getLabel: (item) => item,
                          selectedItem: networkType,
                          hintText: StringKeys.networkType,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// Wifi Settings
            if (isWifi)
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.wifiSSID,
                      value: state.configuration?['networkSSID'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('networkSSID', newValue);
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.wifiPassword,
                      value: state.configuration?['networkPassword'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('networkPassword', newValue);
                      },
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 16),

            if (isWifi)
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.signalStrength,
                      value: state.configuration?['signalStrength'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('signalStrength', newValue);
                      },
                    ),
                  ),
                ],
              ),

            /// Ethernet Settings
            if (!isWifi) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.ipAddress,
                      value: state.configuration?['ipAddress'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('ipAddress', newValue);
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.subnetMask,
                      value: state.configuration?['subnetMask'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('subnetMask', newValue);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.gateway,
                      value: state.configuration?['gateway'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('gateway', newValue);
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SettingsTextField(
                      label: StringKeys.dns,
                      value: state.configuration?['dns'] ?? '',
                      onChanged: (newValue) {
                        context
                            .read<DeviceManagementCubit>()
                            .updateConfiguration('dns', newValue);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}
