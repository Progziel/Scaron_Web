// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:elios_app/presentation/logic/listing/device_management/device_list_cubit.dart';

// class SwitchField extends StatelessWidget {
//   final String label;
//   final String configKey;
//   final bool value;

//   const SwitchField({
//     Key? key,
//     required this.label,
//     required this.configKey,
//     required this.value,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey[700],
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//           Switch(
//             value: value,
//             onChanged: (newValue) {
//               context
//                   .read<DeviceManagementCubit>()
//                   .updateConfiguration(configKey, newValue);
//             },
//             activeColor: Colors.orange,
//             materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
//           ),
//         ],
//       ),
//     );
//   }
// }
