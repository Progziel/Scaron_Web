import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart'
    show DeviceManagementCubit;
import 'package:elios_app/presentation/logic/listing/device_management_state.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/advance_settting_form.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/featured_setting_form.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/gn_port_form.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/grid_setting_form.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/inverter_battery_setting.dart'
    show InverterBatterySettingForm;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'inverter_network_settingform.dart';

class InverterConfigurationForm extends StatelessWidget {
  const InverterConfigurationForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[200]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (state.selectedTabIndex == 0) // Battery Setting
                  const InverterBatterySettingForm(),
                if (state.selectedTabIndex == 1) // Network Setting
                  const InverterNetworkSettingForm(),
                if (state.selectedTabIndex == 2) // Grid Settings
                  const GridSettingsForm(),
                if (state.selectedTabIndex == 3) // Feature Setting
                  const FeatureSettingForm(),
                if (state.selectedTabIndex == 4) // Advance Setting
                  const AdvanceSettingForm(),
                if (state.selectedTabIndex == 5) // GEN Port
                  const GENPortForm(),
              ],
            ),
          ),
        );
      },
    );
  }
}
