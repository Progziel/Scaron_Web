import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/view/auth/auth_layout.dart';
import 'package:elios_app/presentation/view/auth/auth_text_field.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/validation_util.dart';
import '../../../logic/auth/auth_cubit.dart';

import '../../../logic/auth/reset_password/reset_password_cubit.dart';
import '../../../logic/auth/reset_password/reset_password_state.dart';

class NewPassword extends StatelessWidget {
  const NewPassword({super.key});

  static final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>ResetPasswordCubit() ,
      child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(builder: (context, state) {
        final cubit = context.read<ResetPasswordCubit>();
        return AuthLayout(
            isLoading: state.isLoading,
            title:StringKeys.newPasswordText,
            subTitle: StringKeys.newPasswordTag,
            buttonText:StringKeys.resetPassword,
            onPressed: () {
       
           cubit.resetPassword( context,);
            
            },
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  AuthTextField(
                    labelText: StringKeys.password,
                    hintText: StringKeys.enterYourPassword,
                     onChanged: (value) => cubit
                      .updateNewPassword(value),
                      validator: (value) => state.isPasswordValid
                        ? null
                        : state.passwordErrorMessage,
                    onFieldSubmitted: (value) {
                      
                        cubit.resetPassword( context,);
                    
                    },
                    isPasswordField: true,
                  ),
                  const SizedBox(height: 24),
                  AuthTextField(
                    labelText: StringKeys.confirmPassword,
                    hintText: StringKeys.confirmPasswordHint,
                     onChanged: (value) => cubit
                      .updateConfirmPassword(value),
                      validator: (value) => state.isConfirmPasswordValid
                        ? null
                        : StringKeys.passwordDontMatch,
                    onFieldSubmitted: (value) {
                     
                      cubit.resetPassword( context,);
                    
                    },
                    isPasswordField: true,
                  ),
                ],
              ),
            ));
      }),
    );
  }
}
