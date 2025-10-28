import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/presentation/logic/settings/change_password/change_pass_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/translation/string_keys.dart';

import '../../../../../../core/widgets/text_field_widget.dart';
import '../../../../../logic/settings/change_password/change_pass_state.dart';

class ChangePassword extends StatelessWidget {
  const ChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=> ChangePasswordCubit(),
      child: BlocBuilder<ChangePasswordCubit , ChangePasswordState>(
        builder: (context,state) {
          final cubit = context.read<ChangePasswordCubit>();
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
             
              Gap(10),
              SizedBox(
                width: 600,
                child: TextFieldWidget(
                          controller: cubit.passwordController,
                          labelText: StringKeys.passwordNew,
                          hintText: StringKeys.newPasswordHint,
                          isPasswordField: true,
                          obscureText:
                              !state.isPasswordVisible, // Fixed: Inverted logic
                          onChanged: (value) => cubit.updateNewPassword(value),
                          errorText: state.isPasswordValid
                              ? null
                              : state.passwordErrorMessage,
                           prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: Color(0xffC0C0C0),
                        size: 18,
                      ),
                        ),
                     
              ),
              Gap(10),
              SizedBox(
                width: 600,
                child: TextFieldWidget(
                          controller: cubit.confirmPasswordController,
                          labelText: StringKeys.confirmPassword,
                          hintText: StringKeys.confirmPasswordHint,
                          isPasswordField: true,
                          obscureText:
                              !state.isConfirmPasswordVisible, // Fixed: Inverted logic
                          onChanged: (value) => cubit.updateConfirmPassword(value),
                          errorText: state.isConfirmPasswordValid
                              ? null
                              : 'Passwords do not match',
                           prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: Color(0xffC0C0C0),
                        size: 18,
                      ),
                        ),
              ),
              Gap(20),
              CustomButton(
                width: 220,
                borderRadius: 10,
                    title: StringKeys.update,
                backgroundColor: AppColors.primary,
                 isLoading: state.isLoading,
                      onTap: state.isLoading
                          ? null
                          : () => cubit.changePassword(context),
              ),
            ],
          ));
        }
      ),
    );
  }
}
