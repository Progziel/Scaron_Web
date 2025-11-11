
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/extension.dart';

import 'package:elios_app/presentation/logic/home/side_panel/side_panel_cubit.dart';
import 'package:flutter/material.dart';
import '../../../initializer.dart';
import '../../../navigation/route_name.dart';
import '../../styles/app_images.dart';
import '../../styles/theme/app_color.dart';
import '../dialog_widget.dart';
import '../elios_png_asset.dart';


class AuthOverlay extends StatelessWidget {
  const AuthOverlay({super.key, required this.sidePanelCubit});
  final SidePanelCubit sidePanelCubit;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    return PopupMenuButton<int>(
      offset: const Offset(0, 40),
      icon: EliosPngAsset(image: AppImages.arrowDown),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: isDark ? const Color(0xff414141) : AppColors.white,
      elevation: 6,
      onSelected: (value) {
        if (value == 0) {
          sidePanelCubit.setSelectedIndex(7, context, RouteName.settings);
        } else if (value == 2) {
          showDialog(
              context: context,
              builder: (context) {
                return DialogWidget(
                image: AppImages.questionMark,
                title: StringKeys.logOutTitle,
                subTitle: StringKeys.logOutSubTitle,
                bnTitle: StringKeys.signOut,
                pressed: () { 
                Navigator.pop(context);
                      localStorage.clear();
           sidePanelCubit.setSelectedIndex(0, context, RouteName.login);
                 },);
              });
         
        }
      },
      itemBuilder: (context) {
        return [
          PopupMenuItem(
            value: 0,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                Icon(
                  Icons.settings_outlined,
                  size: 16,
                  color: isDark ? Colors.white : const Color(0xff667085),
                ),
                const SizedBox(width: 8),
                Text(
                  StringKeys.settings,
                  style: TextStyle(
                    color: isDark ? Colors.white : const Color(0xff667085),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // PopupMenuItem(
          //   value: 1,
          //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Row(
          //         children: [
          //           Icon(
          //             isDark
          //                 ? Icons.light_mode_outlined
          //                 : Icons.dark_mode_outlined,
          //             size: 16,
          //             color: isDark ? Colors.white : const Color(0xff667085),
          //           ),
          //           const SizedBox(width: 8),
          //           Text(
          //             isDark ? "Light Mode" : "Dark Mode",
          //             style: TextStyle(
          //               color: isDark ? Colors.white : const Color(0xff667085),
          //               fontSize: 13,
          //               fontWeight: FontWeight.w600,
          //             ),
          //           ),
          //         ],
          //       ),
          //       const SizedBox(width: 3),
          //       ThemeSwitch(
          //         onToggle: () {
          //           Navigator.pop(context);
          //         },
          //       ),
          //     ],
          //   ),
          // ),
          PopupMenuItem(
            value: 2,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                Icon(
                  Icons.logout,
                  size: 16,
                  color: isDark ? Colors.white : const Color(0xff667085),
                ),
                const SizedBox(width: 8),
                Text(
                  StringKeys.signOut,
                  style: TextStyle(
                    color: isDark ? Colors.white : const Color(0xff667085),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ];
      },
    );
  }
}
