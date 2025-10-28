import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/presentation/logic/settings/security/security_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../../core/styles/app_styles.dart';
import '../../../../../core/utils/app_logger_util.dart';
import '../../../../../core/utils/date_helpers.dart';
import '../../../../../core/widgets/app_indicator.dart';
import '../../../../../core/widgets/no_data_widget.dart';
import '../../../../../core/widgets/switch_widget.dart';
import '../../../../../initializer.dart';
import '../../../../../navigation/route_name.dart';
import '../../../../logic/settings/security/security_state.dart';

class SettingsSecurity extends StatelessWidget {
  const SettingsSecurity({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=> SecurityCubit(),
      child: BlocBuilder<SecurityCubit, SecurityState>(
        builder: (context,state) {
          final cubit = context.read<SecurityCubit>();
          return Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(StringKeys.passwordText,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                color: Color(0xff4A4A68))),
                      SpaceH10(),
                       CustomButton(
                        width: 200,
                              title: StringKeys.changePasswordText,
                              backgroundColor: Colors.white,
                              borderColor: AppColors.primary,
                           
                              textColor: AppColors.primary,
                              onTap: () {
                                AppNavigation.pushNamed(RouteName.changePassword);
                              },
                            ),
                      ],
                    ),
                  ),
                     SpaceH20(),
                    Text(
                          StringKeys.twoFacAuth,
                          style: AppStyles.subHeading(color: AppColors.themeTextDark2),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          StringKeys.twoFacAuthSubtitle,
                          style: AppStyles.body(),
                        ),
                        const SizedBox(height: 15),
                        Builder(
                          builder: (context) {
                            AppLogger.info('SecurityState: tfaEnabled=${state.user?.TFA_enabled}, isLoading=${state.isLoading}');
                            return Row(
                          
                              children: [
                                Text(
                                  StringKeys.enableText,
                                  style: AppStyles.subHeading(color: AppColors.themeTextDark2),
                                ),
                                SpaceW20(),
                                SwitchWidget(
                                  value: state.user?.TFA_enabled ?? localStorage.getUser()?.TFA_enabled ?? false,
                                  onChanged: state.isLoading
                                      ? null
                                      : (value) {
                                          cubit.toggleTFA(context, value);
                                        },
                                ),
                              ],
                            );
                          },
                        ),
                
              SpaceH40(),
                        Text(
                          StringKeys.activeSessions,
                          style: AppStyles.subHeading(color: AppColors.themeTextDark2),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          height: 400,
                          child: Builder(
                            builder: (context) {
                              if (state.isLoading) {
                                return const Center(child: AppIndicator());
                              }
                             
                              if (state.sessions.isEmpty) {
                                return  Center(
                                  child: NoDataWidget(onTap: (){
                                  cubit.fetchActiveSessions();
                                  },),
                                );
                              }
                              return SingleChildScrollView(
                                child: Column(
                                  children: state.sessions.map((session) {
                                    return Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.only(bottom: 16),
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[50],
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.grey[200]!),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            session.deviceInfo ?? '$StringKeys.unknownDevice',
                                            style: AppStyles.body(
                                      
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black87,
                                            ),
                                          ),
                                           const SizedBox(height: 5),
                                          Text(
                                            '${StringKeys.sessionId}: ${session.sessionId}',
                                            style: AppStyles.body(
                                           
                                              color: Colors.grey[600]!,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            session.location ?? '$StringKeys.unknownLocation',
                                            style: AppStyles.body(
                                            
                                              color: Colors.grey[600]!,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            '${StringKeys.lastActive}: ${DateHelpers.formatDateString(session.lastActive ?? '') }-${DateHelpers.formatTime(session.lastActive ?? '') }',
                                            style: AppStyles.body(
                                          
                                              color: Colors.grey[600]!,
                                            ),
                                          ),
                                          
                                      
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 30),
                        Center(
                          child: CustomButton(
                            width: 420,
                            title: StringKeys.signoutAllDevices,
                            backgroundColor: Colors.transparent,
                            borderColor: AppColors.darkGrey,
                            textColor: AppColors.darkGrey,
                            onTap: () {
                              cubit.logoutAllSessions(context);
                            },
                          ),
                        ),
               
                        ]),
            ));
        }
      ),
    );
  }


}
