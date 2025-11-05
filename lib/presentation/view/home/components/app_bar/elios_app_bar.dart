import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/core/widgets/overlays/auth_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/notifications/notification_cubit.dart';
import '../../../../../core/styles/theme/app_color.dart';
import '../../../../../core/styles/app_images.dart';
import '../../../../logic/home/side_panel/side_panel_cubit.dart';
import '../../../../logic/home/side_panel/side_panel_state.dart';
import '../../../../logic/notifications/notification_state.dart';
import '../../../../logic/settings/user_profile/user_cubit.dart';
import '../../../../logic/settings/user_profile/user_state.dart';
import '../../../../../data/models/user_model/user_model.dart';
import '../../../../../core/widgets/overlays/notification_overlay.dart';

class EliosAppBar extends StatelessWidget {
  const EliosAppBar({super.key});

  static late OverlayEntry _currentNotificationDialog;
  @override
  Widget build(BuildContext context) {
  
    final sidePanelCubit = context.read<SidePanelCubit>();
    _currentNotificationDialog = OverlayEntry(builder: (_) {
      return NotificationOverlay(
        overlayEntry: _currentNotificationDialog,
        sidePanelCubit: sidePanelCubit,
       
      );
    });
    // ** OPENING NOTIFICATION OVERLAY ** //
    // ---------------------------------- //

    return BlocBuilder<SidePanelCubit, SidePanelState>(
      builder: (sidePanelContext, sidePanelState) {
        return Container(
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border(
                bottom: BorderSide(
              color: Colors.grey.withValues(alpha: 0.5),
            )),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const SizedBox(width: 8),
              if (!context.isSmallerThanDesktop) ...[
                // ✅ USE UserProfileCubit STATE FOR WELCOME MESSAGE WITH NAME
                BlocBuilder<UserProfileCubit, UserProfileState>(
                  builder: (context, userProfileState) {
                    final userName = userProfileState.user?.name ?? 
                                    sidePanelState.appUser.name ?? 
                                    "Jack";
                    return Text(
                      "Welcome $userName",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
              ],
              Spacer(),
              if (!context.isSmallerThanDesktop)
                BlocBuilder<NotificationCubit, NotificationState>(
                  builder: (notificationContext, notificationState) {
                    return InkWell(
                      onTap: () {
                        Overlay.of(context).insert(_currentNotificationDialog);
                      },
                      child: Row(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Image.asset(AppImages.bell),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: AppColors.redText,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Notification",
                            style: TextStyle(
                              color: AppColors.greyishBlack,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8),
                          EliosPngAsset(image: AppImages.arrowDown),
                        ],
                      ),
                    );
                  },
                ),
              const SizedBox(width: 20),
              // ✅ USE UserProfileCubit STATE FOR PROFILE INFO
              BlocBuilder<UserProfileCubit, UserProfileState>(
                builder: (context, userProfileState) {
                  final user = userProfileState.user ?? sidePanelState.appUser;
                  final profileImage = user.profileImage;
                  final userName = user.name ?? "Jack Daniels";
                  final userRole = user.role != null 
                      ? userRoleToString(user.role!)
                      : 'Admin';
                  
                  return Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.primary,
                            width: 0.8,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: CircleAvatar(
                          radius: 20,
                          backgroundImage:
                              profileImage != null && profileImage.isNotEmpty
                                  ? NetworkImage(profileImage)
                                  : AssetImage(AppImages.dummyUser),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userName,
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.black,
                            ),
                          ),
                          Text(
                            userRole,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(width: 10),
              AuthOverlay(sidePanelCubit: sidePanelCubit),
              const SizedBox(width: 5),
            ],
          ),
        );
      },
    );
  }
}
