import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/widgets/overlays/code_verification_dialog.dart';

class ChangePassword extends StatelessWidget {
  const ChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return EliosContainerLayout(
        child: Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Enter your new password below to reset your account access.",
          style: TextStyle(
            color: Color(0xff4A4A68),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        Divider(),
        Gap(10),
        SizedBox(
          width: 600,
          child: SettingsTextField(
            label: "Current password",
            onChanged: (val) {},
            hint: "******************",
          ),
        ),
        Gap(10),
        SizedBox(
          width: 600,
          child: SettingsTextField(
            label: "New password",
            onChanged: (val) {},
            hint: "enter your new password",
          ),
        ),
        Gap(10),
        SizedBox(
          width: 600,
          child: SettingsTextField(
            label: "Confirm password",
            onChanged: (val) {},
            hint: "confirm password",
          ),
        ),
        Gap(20),
        CustomButton(
          width: 220,
          borderRadius: 10,
          title: "Confirm",
          backgroundColor: AppColors.primary,
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => CodeVerificationDialog(),
            );
          },
        ),
      ],
    ));
  }
}
