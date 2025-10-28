import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/logic/auth/forgot_password/forgot_pass_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/view/auth/auth_layout.dart';

import '../../../../core/utils/validation_util.dart';
import '../../../logic/auth/auth_cubit.dart';
import '../../../logic/auth/forgot_password/forgot_pass_state.dart';
import '../auth_text_field.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  static final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgotPassCubit(),
      child: BlocBuilder<ForgotPassCubit, ForgotPassState>(
       builder: (context, state) {
        final cubit = context.read<ForgotPassCubit>();
        return AuthLayout(
            isLoading: state.isLoading,
            title: StringKeys.forgotPassword,
            subTitle:  StringKeys.enterYourEmailToReset,
            buttonText: StringKeys.resetPassword,
            onPressed: () {
              final validate = formKey.currentState!.validate();
              if (validate) {
                cubit.onForgotPass(context);
              }
            },
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  AuthTextField(
                    labelText: StringKeys.email,
                    hintText:  StringKeys.enterYourEmail,
                       validator: (value) => Validators.isValidEmail(value ?? '')
                        ? null
                        : StringKeys.emailError,
                    onChanged: (value) {
                      cubit.updateEmail(value);
                    },
                    onFieldSubmitted: (value) {
                      final validate = formKey.currentState!.validate();
                      if (validate) {
                        cubit.onForgotPass(context);
                      }
                    },
                  ),
                ],
              ),
            ));
      }),
    );
  }
}
