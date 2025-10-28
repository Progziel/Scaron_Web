// import 'package:elios_app/core/translation/string_keys.dart';
// import 'package:elios_app/presentation/view/devicemanagement/components/device_switch_field.dart';
// import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;

// class BackupSettingForm extends StatelessWidget {
//   const BackupSettingForm({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
//       builder: (context, state) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               StringKeys.backupSettingTitle,  

//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 20),
//             Row(
//               children: [
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.minBackupVoltage, 
//                     value: state.configuration?['backupVoltage'] ?? '48.0',
//                     onChanged: (newValue) {
//                       context
//                           .read<DeviceManagementCubit>()
//                           .updateConfiguration('backupVoltage', newValue);
//                     },
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.maxBackupVoltage,
//                     value: state.configuration?['backupCapacity'] ?? '50.0',
//                     onChanged: (newValue) {
//                       context
//                           .read<DeviceManagementCubit>()
//                           .updateConfiguration('backupCapacity', newValue);
//                     },
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             Row(
//               children: [
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.maxChargePower, 
//                     value: state.configuration?['maximumChargePower'] ?? '48.0',
//                     onChanged: (newValue) {
//                       context
//                           .read<DeviceManagementCubit>()
//                           .updateConfiguration('maximumChargePower', newValue);
//                     },
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.maxDischargePower, 
//                     value: state.configuration?['maximumDischargePower'] ?? '50.0',
//                     onChanged: (newValue) {
//                       context
//                           .read<DeviceManagementCubit>()
//                           .updateConfiguration('maximumDischargePower', newValue);
//                     },
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.minStartupBatteryCapacity, 
//                     value: state.configuration?['backupVoltage'] ?? '48.0',
//                     onChanged: (newValue) {
//                       context
//                           .read<DeviceManagementCubit>()
//                           .updateConfiguration('backupVoltage', newValue);
//                     },
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 24),
//             SwitchField(
//               label: StringKeys.backupOutputLabel, 
//               configKey: 'backupoutput',
//               value: state.configuration?['backupoutput'] ?? true,
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
