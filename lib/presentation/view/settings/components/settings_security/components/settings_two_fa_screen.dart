import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/core/widgets/overlays/elios_alert_dialog.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import '../../../../../../core/styles/theme/app_color.dart';
import '../../../../auth/auth_text_field.dart';

class SettingsTwoFaScreen extends StatefulWidget {
  const SettingsTwoFaScreen({super.key});

  @override
  State<SettingsTwoFaScreen> createState() => _SettingsTwoFaScreenState();
}

class _SettingsTwoFaScreenState extends State<SettingsTwoFaScreen> {
  List<String> code = List.filled(6, "");

  void updateCode(String value, int index, BuildContext context) {
    setState(() => code[index] = value);
    if (value.isNotEmpty && index < 5) {
      FocusScope.of(context).nextFocus();
    }
    if (value.isEmpty && index > 0) {
      FocusScope.of(context).previousFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        EliosContainerLayout(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  "Two-factor authentication",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff4A4A68),
                  ),
                ),
              ),
              Divider(),
              const SizedBox(height: 20),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xffFFB200),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(20),
                child: EliosPngAsset(
                  image: AppImages.email,
                ),
              ),
              const SizedBox(height: 32),
              // Title
              const Text(
                'Verify Email',
                style: TextStyle(
                  fontSize: 30,
                  color: Color(0xff333333),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              // Subtitle
              const Text(
                'We sent a verification code to example@email.com\nEnter the 6-digit code to continue',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  color: Color(0xff3F3F3F),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 28),
              // Enter Code label
              const Text(
                'Enter Code',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xff333333),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              // OTP boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (index) {
                  return Padding(
                    padding: EdgeInsets.only(right: index != 5 ? 12 : 0),
                    child: SizedBox(
                      width: 50,
                      child: AuthTextField(
                        fillColor: const Color(0xffFCFCFF),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(1),
                        ],
                        contentPaddng: EdgeInsets.symmetric(horizontal: 15),
                        labelText: "",
                        onChanged: (value) => updateCode(value, index, context),
                        onFieldSubmitted: (_) {},
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 12),
              // Subtle spam note
              Text(
                "Check your spam folder if you don’t see the email",
                style: TextStyle(
                  fontSize: 13,
                  color: const Color(0xff758098).withOpacity(0.66),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 18),
              // Resend code row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Didn't receive the code?",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "Resend Code",
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              CustomButton(
                borderRadius: 10,
                width: 200,
                title: "Verify Email",
                backgroundColor: AppColors.primary,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => EliosAlertDialog(
                      asset: AppImages.success,
                      title: "Email Verified!",
                      subTitle:
                          "Your email has been successfully verified. You can now access your dashboard.",
                      buttonText: "Continue to Dashboard ",
                      onTap: () {
                        AppNavigation.pop();
                      },
                    ),
                  );
                },
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
        Spacer(),
      ],
    );
  }
}
