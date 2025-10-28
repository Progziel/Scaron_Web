// import 'package:elios_app/core/styles/app_images.dart';
// import 'package:elios_app/core/styles/theme/app_color.dart';
// import 'package:elios_app/core/translation/string_keys.dart';
// import 'package:elios_app/navigation/app_navigation.dart';
// import 'package:elios_app/navigation/route_name.dart';
// import 'package:elios_app/presentation/logic/settings/settings_cubit.dart'
//     show SettingsCubit;
// import 'package:elios_app/core/widgets/custom_button.dart';
// import 'package:elios_app/presentation/logic/settings/settings_state.dart';
// import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart' show FilteringTextInputFormatter;

// class ProfileData extends StatelessWidget {
//   final SettingsState state;
//   final SettingsCubit cubit;

//   const ProfileData({super.key, required this.state, required this.cubit});
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   width: 80,
//                   height: 80,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: AppColors.primary,
//                       width: 3,
//                     ),
//                   ),
//                   child: CircleAvatar(
//                     radius: 38,
//                     backgroundColor: Colors.grey[200],
//                     backgroundImage: state.user.profileImage != null
//                         ? NetworkImage(state.user.profileImage!)
//                         : AssetImage(AppImages.dummyUser),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 // Name and Email
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       state.user.name ?? StringKeys.fullNameHintText,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       state.user.email ?? StringKeys.emailHintext,
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(height: 32),

//             // Form Fields
//             Row(
//               children: [
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.fullName,
//                     value: state.user.name ?? StringKeys.fullNameHintText,
//                     onChanged: (val) {
//                       // state.user.name = val;
//                     },
//                   ),
//                 ),
//                 const SizedBox(width: 24),
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.email,
//                     value: state.user.email ?? StringKeys.emailHintext,
//                     readOnly: true,
//                     onChanged: (value) {},
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 24),

//             Row(
//               children: [
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.genderHintText,
//                     value: StringKeys.genderHintText,
//                     onChanged: (value) {},
//                   ),
//                 ),
//                 const SizedBox(width: 24),
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.country,
//                     value: StringKeys.countryHintext,
//                     onChanged: (value) {},
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 24),
//            Row(
//               children: [
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.phone,
//                     value: state.user.phoneNumber ?? StringKeys.phoneHintext,
//                     keyboardType: TextInputType.phone,
//                     inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//                     onChanged: (value) {
//                       // state.user.phoneNumber = value;
//                     },
//                   ),
//                 ),
//                 const SizedBox(width: 24),
//                 Expanded(
//                   child: SettingsTextField(
//                     label: StringKeys.language,
//                     value: StringKeys.languageHinText,
//                     onChanged: (value) {},
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 32),
//             CustomButton(
//               width: 120,
//               title: StringKeys.edit,
//               backgroundColor: AppColors.primary,
//               isLoading: state.isLoading,
//               onTap: () {
//              AppNavigation.pushNamed(RouteName.usereditprofile);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
