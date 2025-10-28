import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../navigation/route_name.dart';

class SettingsSecurity extends StatelessWidget {
  const SettingsSecurity({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(StringKeys.passwordText,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: Color(0xff4A4A68))),
                const SizedBox(height: 4),
                Text(StringKeys.lastChangeDaystext,
                    style: const TextStyle(
                      color: Color(0xffA6A6A6),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    )),
                const SizedBox(height: 10),
                Row(
                  children: [
                    CustomButton(
                      title: StringKeys.changePasswordText,
                      backgroundColor: Colors.white,
                      borderColor: AppColors.primary,
                      borderRadius: 10,
                      textColor: AppColors.primary,
                      onTap: () {
                        AppNavigation.pushNamed(RouteName.changePassword);
                      },
                    ),
                    Spacer(),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildSection(
            title: StringKeys.twoFactorAutentication,
            subtitle: "Add an extra layer of security to your account",
            subtitleRich: TextSpan(
              text: "${StringKeys.statusText}: ",
              style: const TextStyle(color: Colors.black, fontSize: 15),
              children: [
                TextSpan(
                  text: StringKeys.enableText,
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      AppNavigation.pushNamed(RouteName.settingsTwoFaScreen);
                    },
                  style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                      fontSize: 15),
                )
              ],
            ),
            trailing: CustomButton(
              width: 120,
              title: StringKeys.disableText,
              backgroundColor: Colors.white,
              borderColor: AppColors.primary,
              borderRadius: 10,
              textColor: AppColors.primary,
              onTap: () {
                AppNavigation.pushNamed(RouteName.settingsTwoFaScreen);
              },
            ),
          ),
          Gap(30),
          Text(
           StringKeys.activeSessionsText,
            style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 20,
                color: Color(0xff4A4A68)),
          ),
          Gap(10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(StringKeys.currentsessiontext,
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            color: Color(0xff4A4A68))),
                    SizedBox(height: 4),
                    Text(StringKeys.windowlanguagetext,
                        style: TextStyle(
                          color: Color(0xffA6A6A6),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        )),
                    SizedBox(height: 4),
                    Text("${StringKeys.lastActiveText}: Now",
                        style: TextStyle(
                          color: Color(0xffA6A6A6),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        )),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xff5DF255),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    StringKeys.currentText,
                    style: TextStyle(
                        fontWeight: FontWeight.w600, color: Colors.black),
                  ),
                )
              ],
            ),
          ),
          Gap(30),
          Row(
            children: [
              CustomButton(
                title: StringKeys.signOutAllDevices,
                backgroundColor: Colors.white,
                borderColor: AppColors.primary,
                borderRadius: 12,
                textColor: AppColors.primary,
                onTap: () {},
              ),
              Spacer(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    String? subtitle,
    TextSpan? subtitleRich,
    required Widget trailing,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: Color(0xff4A4A68))),
                const SizedBox(height: 4),
                if (subtitle != null)
                  Text(subtitle,
                      style: const TextStyle(
                        color: Color(0xffA6A6A6),
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      )),
                const SizedBox(height: 4),
                if (subtitleRich != null) RichText(text: subtitleRich),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
