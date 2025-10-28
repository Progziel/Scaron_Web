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

class NetworkSettingForm extends StatelessWidget {
  const NetworkSettingForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              StringKeys.networkSettingTitle,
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
                        StringKeys.networkTypeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        height: 50,
                        child: EliosDropdown<String>(
                          items: const [
                            StringKeys.networkWifi,
                            StringKeys.networkEthernet
                          ],
                          onItemSelected: (value) {
                            context
                                .read<DeviceManagementCubit>()
                                .updateConfiguration('networkType', value);
                          },
                          getLabel: (item) => item,
                          selectedItem: state.configuration?['networkType'] ??
                              StringKeys.networkWifi,
                          hintText: StringKeys.networkTypeHint,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        StringKeys.networkTypeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        height: 50,
                        child: EliosDropdown<String>(
                          items: const [
                            StringKeys.networkWifi,
                            StringKeys.networkEthernet
                          ],
                          onItemSelected: (value) {
                            context
                                .read<DeviceManagementCubit>()
                                .updateConfiguration('networkType', value);
                          },
                          getLabel: (item) => item,
                          selectedItem: state.configuration?['networkType'] ??
                              StringKeys.networkWifi,
                          hintText: StringKeys.networkTypeHint,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    label: StringKeys.wifiPasswordLabel,
                    value: state.configuration?['networkPassword'] ?? '',
                    onChanged: (newValue) {
                      context
                          .read<DeviceManagementCubit>()
                          .updateConfiguration('networkPassword', newValue);
                    },
                  ),
                ),
                // const SizedBox(width: 16),
                // const Text(StringKeys.signalStrengthLabel),
              ],
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }
}
