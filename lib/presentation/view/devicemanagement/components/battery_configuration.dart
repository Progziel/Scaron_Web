// import 'package:elios_app/presentation/view/devicemanagement/components/backup_setting_form.dart';
// import 'package:elios_app/presentation/view/devicemanagement/components/battery_setting_form.dart';
// import 'package:elios_app/presentation/view/devicemanagement/components/network_setting_form.dart' show NetworkSettingForm;
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:elios_app/presentation/logic/listing/device_management/device_list_cubit.dart';
// import 'package:elios_app/presentation/logic/listing/device_management/device_list_state.dart';
// class BatteryConfigurationForm extends StatelessWidget {
//   const BatteryConfigurationForm({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<DeviceListCubit, DeviceListState>(
//       builder: (context, state) {
//         return SingleChildScrollView(
//           child: Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey[200]!),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (state.selectedTabIndex == 0) // Battery setting
//                   const BatterySettingForm(),
//                 if (state.selectedTabIndex == 1) // Backup setting
//                   const BackupSettingForm(),
//                 if (state.selectedTabIndex == 2) // Network setting
//                   const NetworkSettingForm(),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }