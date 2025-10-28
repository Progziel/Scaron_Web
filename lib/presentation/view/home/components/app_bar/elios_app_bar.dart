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
import '../../../../../core/widgets/overlays/notification_overlay.dart';

class EliosAppBar extends StatelessWidget {
  const EliosAppBar({super.key});

  static late OverlayEntry _currentNotificationDialog;
  @override
  Widget build(BuildContext context) {
    final notificationCubit = context.read<NotificationCubit>();
    final sidePanelCubit = context.read<SidePanelCubit>();
    _currentNotificationDialog = OverlayEntry(builder: (_) {
      return NotificationOverlay(
        overlayEntry: _currentNotificationDialog,
        sidePanelCubit: sidePanelCubit,
        notificationCubit: notificationCubit,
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
                Text(
                  sidePanelState.appBarTitle,
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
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
                      sidePanelState.appUser.profileImage != null &&
                              sidePanelState.appUser.profileImage!.isNotEmpty
                          ? NetworkImage(sidePanelState.appUser.profileImage!)
                          : AssetImage(AppImages.dummyUser),
                ),
              ),
              const SizedBox(width: 5),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sidePanelState.appUser.name ?? "Jack Daniels",
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.black,
                    ),
                  ),
                  Text(
                    'Admin',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.grey,
                    ),
                  ),
                ],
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
