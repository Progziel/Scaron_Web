// import 'package:elios_app/core/translation/string_keys.dart';
// import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart';
// import 'package:elios_app/presentation/logic/listing/device_management_state.dart';
// import 'package:elios_app/presentation/view/devicemanagement/components/device_switch_field.dart';
// import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart'
//     show SettingsTextField;
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class BatterySettingForm extends StatelessWidget {
//   const BatterySettingForm({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
// //       builder: (context, state) {
// //         return Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const Text(
// //               StringKeys.batteryText,
// //               style: TextStyle(
// //                 fontSize: 18,
// //                 fontWeight: FontWeight.bold,
// //                 color: Colors.black87,
// //               ),
// //             ),
// //             const SizedBox(height: 20),
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.batterySelectionText,
// //                     value: state.configuration!['batterySelection'] ?? 'PYLCN',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('batterySelection', newValue);
// //                     },
// //                   ),
// //                 ),
// //                 const SizedBox(width: 16),
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.commAddressText,
// //                     value: state.configuration!['commAddress'] ?? '',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('commAddress', newValue);
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 16),
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.maxChargePowerText,
// //                     value: state.configuration!['maximumChargePower'] ?? '100000',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('maximumChargePower', newValue);
// //                     },
// //                   ),
// //                 ),
// //                 const SizedBox(width: 16),
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.maxDischargePowerText,
// //                     value:
// //                         state.configuration!['maximumDischargePower'] ?? '100000',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('maximumDischargePower', newValue);
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             ),
            
// //             const SizedBox(height: 16),
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: SettingsTextField(
                  
// //                     label: StringKeys.capacityOfChargeEndText,
// //                     value: state.configuration!['capacityOfChargeEnd'] ?? '100',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('capacityOfChargeEnd', newValue);
// //                     },
// //                   ),
// //                 ),
// //                 const SizedBox(width: 16),
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.capacityOfDischargeEndText,
// //                     value: state.configuration!['capacityOfDischargeEnd'] ?? '25',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('capacityOfDischargeEnd', newValue);
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 16),
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.dischargeEndSOCText,
// //                     value: state.configuration!['dischargeEndSOC'] ?? '5',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('dischargeEndSOC', newValue);
// //                     },
// //                   ),
// //                 ),
// //                 const SizedBox(width: 16),
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.startForceChargingText,
// //                     value: state.configuration!['startForceCharging'] ?? '10',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('startForceCharging', newValue);
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 16),
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.stopForceChargingText,
// //                     value: state.configuration!['stopForceCharging'] ?? '15',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('stopForceCharging', newValue);
// //                     },
// //                   ),
// //                 ),
// //                 const SizedBox(width: 16),
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.maxInputPowerText,
// //                     value: state.configuration!['maximumInputPower'] ?? '100000',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('maximumInputPower', newValue);
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 16),
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.maxGridForceChargePowerText,
// //                     value:
// //                         state.configuration!['maximumGridForceChargePower'] ??
// //                             '400',
// //                     onChanged: (newValue) {
// //                       context.read<DeviceManagementCubit>().updateConfiguration(
// //                           'maximumGridForceChargePower', newValue);
// //                     },
// //                   ),
// //                 ),
// //                 const SizedBox(width: 16),
// //                 Expanded(
// //                   child: SettingsTextField(
// //                     label: StringKeys.deviceNameText,
// //                     value: state.configuration!['deviceName'] ??
// //                         'e.g. Soliv.hybrid.00',
// //                     onChanged: (newValue) {
// //                       context
// //                           .read<DeviceManagementCubit>()
// //                           .updateConfiguration('deviceName', newValue);
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 24),
// //             SwitchField(
// //               label: StringKeys.feedInBatteryPowerToGridText,
// //               configKey: 'feedInBatteryPowerToGrid',
// //               value: state.configuration!['feedInBatteryPowerToGrid'] ?? true,
// //             ),
// //             const SizedBox(height: 16),
// //             SwitchField(
// //               label: StringKeys.chargeByGridText,
// //               configKey: 'chargeByGrid',
// //               value: state.configuration!['chargeByGrid'] ?? true,
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }
// // }
