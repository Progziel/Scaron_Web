

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;
// import 'package:elios_app/presentation/logic/listing/device_management/device_list_cubit.dart';
// import 'package:elios_app/presentation/logic/listing/device_management/device_list_state.dart';
// class DeviceTabsSidebar extends StatelessWidget {
//   final String deviceType;

//   const DeviceTabsSidebar({
//     Key? key,
//     required this.deviceType,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//       return BlocBuilder<DeviceListCubit, DeviceListState>(
//       builder: (context, state) {
//         List<String> tabs;

//         if (deviceType.toLowerCase() == 'inverter') {
//           tabs = [
//             'Battery Setting',
//             'Network Setting',
//             'Grid Settings',
//             'Feature Setting',
//             'Advance Setting',
//             'GEN Port',
//           ];
//         } else {
//           tabs = [
//             'Battery setting',
//             'Backup setting',
//             'Network setting',
//           ];
//         }

//         return Container(
//           decoration: BoxDecoration(
//             color: Colors.grey[50],
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Column(
//             children: tabs.asMap().entries.map((entry) {
//               int index = entry.key;
//               String tab = entry.value;
//               bool isSelected = state.selectedTabIndex == index;

//               return GestureDetector(
//                 onTap: () {
//                   context.read<DeviceManagementCubit>().setSelectedTab(index);
//                 },
//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//                   decoration: BoxDecoration(
//                     color: isSelected
//                         ? Colors.orange.withOpacity(0.1)
//                         : Colors.transparent,
//                     border: Border(
//                       left: BorderSide(
//                         color: isSelected ? Colors.orange : Colors.transparent,
//                         width: 3,
//                       ),
//                     ),
//                   ),
//                   child: Text(
//                     tab,
//                     style: TextStyle(
//                       color: isSelected ? Colors.orange : Colors.grey[600],
//                       fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         );
//       },
//     );
//   }
// }
