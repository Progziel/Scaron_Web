import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../presentation/view/auth/auth_text_field.dart';

class CodeVerificationDialog extends StatefulWidget {
  const CodeVerificationDialog({super.key});

  @override
  State<CodeVerificationDialog> createState() => _CodeVerificationDialogState();
}

class _CodeVerificationDialogState extends State<CodeVerificationDialog> {
  List<String> otp = List.filled(5, "");
  int resendSeconds = 30;

  void updateOTP(String digit, int index, BuildContext context) {
    if (index >= 0 && index < 5) {
      setState(() {
        otp[index] = digit;
      });
      if (index < 4 && digit.isNotEmpty) {
        FocusScope.of(context).nextFocus();
      }
    }
  }

  void removeDigit(int index, BuildContext context) {
    if (index >= 0 && index < 5) {
      setState(() {
        otp[index] = '';
      });
      if (index > 0) {
        FocusScope.of(context).previousFocus();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: SizedBox(
        width: 450,
        child: EliosContainerLayout(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Enter Verification Code',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff4A4A68),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                Text(
                  'A 5-digit verification code has been sent to your registered email.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xff4A4A68),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                    5,
                    (index) => SizedBox(
                      width: 50,
                      child: AuthTextField(
                        fillColor: Color(0xff918b8b).withOpacity(0.17),
                        contentPaddng: EdgeInsets.symmetric(horizontal: 15),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(1),
                        ],
                        labelText: "",
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            updateOTP(value, index, context);
                          } else {
                            removeDigit(index, context);
                          }
                          if (index == 4 && value.isNotEmpty) {
                            FocusScope.of(context).unfocus();
                          }
                        },
                        onFieldSubmitted: (value) {},
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 32),
                CustomButton(
                  borderRadius: 10,
                  title: "Verify",
                  backgroundColor: AppColors.primary,
                  onTap: () {
                    AppNavigation.pop();
                  },
                ),
                SizedBox(height: 16),
                CustomButton(
                  borderRadius: 10,
                  title: "Resend in ${resendSeconds}s",
                  backgroundColor: AppColors.white,
                  borderColor: Color(0xff797979),
                  textColor: Color(0xff797979),
                  onTap: () {
                    AppNavigation.pop();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
