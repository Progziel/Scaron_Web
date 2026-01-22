import 'package:elios_app/core/styles/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/view/auth/auth_layout.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/validation_util.dart';
import '../../../../initializer.dart';
import '../auth_text_field.dart';
import '../../../logic/auth/login/login_cubit.dart';
import '../../../logic/auth/login/login_state.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  static final formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    // Load saved credentials if remember me is enabled
    final isRemember = localStorage.getIsRemember();
    final savedEmail = isRemember ? localStorage.getRememberedEmail() : null;
    final savedPassword =
        isRemember ? localStorage.getRememberedPassword() : null;

    _emailController = TextEditingController(text: savedEmail ?? '');
    _passwordController = TextEditingController(text: savedPassword ?? '');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = LoginCubit();
        // Sync controllers with cubit's loaded values
        if (cubit.email.isNotEmpty) {
          _emailController.text = cubit.email;
        }
        if (cubit.password.isNotEmpty) {
          _passwordController.text = cubit.password;
        }
        return cubit;
      },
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
                    controller: _emailController,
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
                    controller: _passwordController,
                    labelText: StringKeys.password,
                    hintText: StringKeys.enterYourPassword,
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: Color(0xffC0C0C0),
                      size: 18,
                    ),
                    onChanged: (value) => cubit.updatePassword(value),
                    validator: (value) =>
                        Validators.isValidEmptyPassword(value ?? '')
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
                                  borderRadius:
                                      BorderRadiusGeometry.circular(4)),
                              checkColor: AppColors.white,
                              value: state.isRemember,
                              onChanged: (_) => cubit.toggleRememberMe(),
                              activeColor: Theme.of(context).primaryColor,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(StringKeys.rememberMe, style: AppStyles.body2()),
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
