import 'package:flutter/material.dart';

import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/utils/validation_util.dart';

class EliosOtpField extends StatefulWidget {
  final void Function(String otp) onComplete;
  const EliosOtpField({super.key, required this.onComplete});

  @override
  State<EliosOtpField> createState() => EliosOtpFieldState();
}

class EliosOtpFieldState extends State<EliosOtpField> {
  final _controllers = List.generate(6, (_) => TextEditingController());
  final _focusNodes = List.generate(6, (_) => FocusNode());
  String otpCode = '';

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(BuildContext context) {
    final otp = _controllers.map((c) => c.text).join();
    widget.onComplete(otp);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(6, (index) {
        return SizedBox(
          width: 50,
          child: TextField(
            onTapOutside: (event) =>
                FocusManager.instance.primaryFocus?.unfocus(),
            controller: _controllers[index],
            focusNode: _focusNodes[index],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            decoration: InputDecoration(
              counterText: "",
              errorText:
                  otpCode.isNotEmpty &&
                      Validators.isValidOtp(otpCode) &&
                      _controllers[index].text.isNotEmpty
                  ? ""
                  : null,
              enabledBorder: _border(color: AppColors.lightGrey),
              focusedBorder: _border(),
              errorBorder: _border(),
              focusedErrorBorder: _border(),
            ),
            onChanged: (value) {
              if (value.isNotEmpty && index < 5) {
                _focusNodes[index + 1].requestFocus();
              } else if (value.isEmpty && index > 0) {
                _focusNodes[index - 1].requestFocus();
              }
              _onChanged(context);
            },
          ),
        );
      }),
    );
  }

  OutlineInputBorder _border({Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color ?? AppColors.primary),
    );
  }
}
