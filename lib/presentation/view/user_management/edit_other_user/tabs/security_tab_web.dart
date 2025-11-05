import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_switch.dart';
import 'package:elios_app/presentation/logic/users_management/other_user_security/other_user_security_cubit.dart';
import 'package:elios_app/presentation/logic/users_management/other_user_security/other_user_security_state.dart';
import 'package:elios_app/core/widgets/elios_button.dart';
import 'package:elios_app/presentation/view/auth/auth_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/utils/spaces_util.dart';

class SecurityTabWeb extends StatelessWidget {
  final String userId;
  const SecurityTabWeb({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=>OtherUserSecurityCubit(userId: userId)) 
      ],
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: BlocBuilder<OtherUserSecurityCubit,OtherUserSecurityState>(
          builder: (context,state) {
            final cubit = context.read<OtherUserSecurityCubit>();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      StringKeys.twoFacAuth,
                      style: AppStyles.subHeading2(),
                    ),
            
                       Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              StringKeys.enableText,
                              style: AppStyles.subHeading2(),
                            ),
                            Builder(
                              builder: (context) {
                                return EliosSwitch(
                                  value: state.tfaPendingValue,
                                  onChanged: state.isLoading2
                                      ? null
                                      : (value) {
                                          cubit.toggleTFA(context, value);
                                        },
                                );
                              }
                            ),
                          ],
                        
                      
                       ),
                    const SizedBox(height: 8),
                    Text(
                      StringKeys.twoFacHintOtherUser,
                      style: AppStyles.body1()
                    ),
                  ],
                ),
                SpaceH20(),
                Divider(color: AppColors.dividerColor),
                            SpaceH20(),
          SizedBox(
                    width: 600,
                    child: Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          StringKeys.changePasswordText,
                          style: AppStyles.subHeading()
                        ),
                      
                        AuthTextField(
                          
                          controller: cubit.passwordController,
                          labelText: StringKeys.passwordNew,
                          hintText: StringKeys.newPasswordHint,
                         prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: Color(0xffC0C0C0),
                            size: 18,
                          ),
                           isPasswordField: true,
                          onChanged: (value) => cubit.updateNewPassword(value),
                        ),
                        
                        AuthTextField(
                          controller: cubit.confirmPasswordController,
                          labelText: StringKeys.confirmPassword,
                          hintText: StringKeys.confirmPasswordHint,
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: Color(0xffC0C0C0),
                            size: 18,
                          ),
                           isPasswordField: true,
                          onChanged: (value) => cubit.updateConfirmPassword(value),
                        ),
                        const SpaceH20(),
                        EliosButton(
                          title: StringKeys.updateText,
                          backgroundColor: AppColors.primary,
                          isLoading: state.isLoading,
                          onTap: state.isLoading
                              ? null
                              : () => cubit.changePassword(context),
                        ),
                      ],
                    ),
                  )
                
              ],
            );
          }
        ),
      ),
    );
  }
}
