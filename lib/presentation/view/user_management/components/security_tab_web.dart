import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_switch.dart';
import 'package:elios_app/presentation/logic/users_management/other_user_security/other_user_security_cubit.dart';
import 'package:elios_app/presentation/logic/users_management/other_user_security/other_user_security_state.dart';
import 'package:elios_app/core/widgets/elios_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/elios_widget_text_field.dart';
import 'package:elios_app/core/widgets/elios_assets.dart';
import 'package:elios_app/core/styles/app_images.dart';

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.79),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppColors.lightGrey.withOpacity(0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    StringKeys.twoFacAuth,
                    style: AppStyles.body(),
                  ),
                  BlocBuilder<OtherUserSecurityCubit, OtherUserSecurityState>(
                    builder: (context, state) {
                      final cubit = context.read<OtherUserSecurityCubit>();
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            StringKeys.enableText,
                            style: AppStyles.body(),
                          ),
                          EliosSwitch(
                            value: state.tfaPendingValue,
                            onChanged: (value) {
                              cubit.setTfaPendingValue(value);
                            },
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    StringKeys.twofachint,
                    style: const TextStyle(fontSize: 12, color: AppColors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Divider(color: AppColors.dividerColor),
            BlocBuilder<OtherUserSecurityCubit, OtherUserSecurityState>(
                builder: (context, state) {
              final cubit = context.read<OtherUserSecurityCubit>();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    StringKeys.changePasswordText,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkGrey,
                    ),
                  ),
                  const SpaceH10(),
                  EliosWidgetTextField(
                    controller: cubit.passwordController,
                    labelText: StringKeys.passwordNew,
                    hintText: StringKeys.newPasswordHint,
                    prefixIcon: const Padding(
                      padding: EdgeInsets.all(20),
                      child: EliosAsset(image: AppImages.lock),
                    ),
                    onChanged: (value) => cubit.updateNewPassword(value),
                  ),
                  const SpaceH10(),
                  EliosWidgetTextField(
                    controller: cubit.confirmPasswordController,
                    labelText: StringKeys.confirmPassword,
                    hintText: StringKeys.confirmPasswordHint,
                    prefixIcon: const Padding(
                      padding: EdgeInsets.all(20),
                      child: EliosAsset(image: AppImages.lock),
                    ),
                    onChanged: (value) => cubit.updateConfirmPassword(value),
                  ),
                  const SpaceH20(),
                  EliosButton(
                    title: StringKeys.updateText,
                    backgroundColor: AppColors.primary,
                    isLoading: state.isLoading,
                    onTap: state.isLoading
                        ? null
                        : () => cubit.updateSecuritySettings(context),
                  ),
                ],
              );
            })
          ],
        ),
      ),
    );
  }
}
