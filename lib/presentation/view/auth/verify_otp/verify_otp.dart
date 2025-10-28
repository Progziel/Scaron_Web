import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/presentation/logic/auth/otp_code/otp_code_cubit.dart';
import 'package:elios_app/presentation/logic/auth/otp_code/otp_code_state.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:elios_app/presentation/view/auth/auth_layout.dart';

import '../../../../core/styles/theme/app_color.dart';
import '../components/otp_field_widget.dart';

class VerifyOtp extends StatelessWidget {
  const VerifyOtp({super.key, required this.email});
  final String email;

  @override
  Widget build(BuildContext context) {
    return  BlocProvider(
      create: (context)=> OtpCubit(),
      child: BlocBuilder<OtpCubit, OtpState>(
        builder: (context,state) {
          final cubit = context.read<OtpCubit>();
          return AuthLayout(
           
              title: StringKeys.verifyOtp,
              subTitle: "${StringKeys.enterOtpTag} $email",
              buttonText: StringKeys.verifyEmail,
              isLoading: state.isLoading,
              onPressed: () {
              cubit.onVerifyAccount(context, email,);
              
              },
              child:Column(
                children: [
                  SpaceH20(),
                   EliosOtpField(
                  onComplete: (otp) {
                    cubit.updateOtp(otp);
                  },
                ),
               SpaceH20(),
                state.resendAvailable
                    ? TextButton(
                        onPressed: () {
                          cubit.startResendTimer(context, email);
                        },
                        child: const Text(
                          StringKeys.resendOtp, 
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    : Text(
                        "${StringKeys.resendOTPIn} ${state.timerSeconds}s",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                ],
              )
           
            );
        }
      ),
    );
  }
}
