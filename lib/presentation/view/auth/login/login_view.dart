import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/view/auth/auth_layout.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/validation_util.dart';
import '../auth_text_field.dart';
import '../../../logic/auth/login/login_cubit.dart';
import '../../../logic/auth/login/login_state.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  static final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          final cubit = context.read<LoginCubit>();
          return AuthLayout(
            isLoading: state.isLoading,
            title: "Real-Time Monitoring Login",
            subTitle: "",
            buttonText: "Sign in",
            onPressed: () {

              if (formKey.currentState!.validate()) {
                cubit.onLogin(context);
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
                    hintText: StringKeys.enterYourEmail,
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: Color(0xffC0C0C0),
                      size: 18,
                    ),
                    validator: (value) => Validators.isValidEmail(value ?? '')
                        ? null
                        : StringKeys.emailError,
                    onChanged: (value) => cubit.updateEmail(value),
                    onFieldSubmitted: (value) {
                      if (formKey.currentState!.validate()) {
                        cubit.onLogin(context);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  AuthTextField(
                    labelText: StringKeys.password,
                    hintText: StringKeys.enterYourPassword,
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: Color(0xffC0C0C0),
                      size: 18,
                    ),
                    onChanged: (value) => cubit.updatePassword(value),
                      validator: (value) => Validators.isValidEmptyPassword(value ?? '')
                        ? null
                        : StringKeys.passwordEmptyError,
                    onFieldSubmitted: (value) {
                      if (formKey.currentState!.validate()) {
                        cubit.onLogin(context);
                      }
                    },
                    isPasswordField: true,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                            children: [
                              SizedBox(
                                width: 18,
                                height: 18,
                                child: Checkbox(
                                  shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(4)
                                  
                                  ),
                                 checkColor: AppColors.white,
                              
                                  value: state.isRemember,
                                  onChanged: (_) => cubit.toggleRememberMe(),
                                  activeColor: Theme.of(context).primaryColor,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                              ),
                              const SizedBox(width: 8),
                               Text(
                                StringKeys.rememberMe,
                                style: AppStyles.body2()
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed: () {
                              AppNavigation.pushNamed(RouteName.forgetPassword);
                            },
                            child: const Text(
                              StringKeys.forgotYourPassword,
                              style: TextStyle(
                                color: Color(0xff4A4A68),
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                    ],
                  ),
                  
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
