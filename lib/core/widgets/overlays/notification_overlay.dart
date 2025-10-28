import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../styles/theme/app_color.dart';
import '../../../presentation/logic/home/side_panel/side_panel_cubit.dart';
import '../../../presentation/logic/notifications/notification_cubit.dart';
import '../../../presentation/logic/notifications/notification_state.dart';

class NotificationOverlay extends StatefulWidget {
  const NotificationOverlay({
    super.key,
    required this.overlayEntry,
    required this.sidePanelCubit,
    required this.notificationCubit,
  });

  final OverlayEntry overlayEntry;
  final NotificationCubit notificationCubit;
  final SidePanelCubit sidePanelCubit;

  @override
  State<NotificationOverlay> createState() => _NotificationOverlayState();
}

class _NotificationOverlayState extends State<NotificationOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );

    // Start the animation
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _animationController.reverse().then((_) {
          widget.overlayEntry.remove();
        });
      },
      child: Material(
        color: Colors.transparent,
        child: SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 70, 140, 0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      )
                    ],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  width: context.width * 0.4,
                  height: context.height * 0.35,
                  child: _buildContent(context),
                  
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return BlocBuilder<NotificationCubit, NotificationState>(
      bloc: widget.notificationCubit,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Text(
                    "Notification",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.close, color: AppColors.black),
                ],
              ),
            ),
            Divider(color: Color(0xffD9D9D9)),
            Expanded(
              child: ListView.separated(
                itemCount: 3,
                separatorBuilder: (context, index) =>
                    Divider(color: Color(0xffD9D9D9)),
                itemBuilder: (context, index) {
                  return ListTile(
                    isThreeLine: true,
                    leading: CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage(AppImages.dummyUser),
                    ),
                    title: Text(
                      "A new hybrid inverter (SN: 1031201243210221) has been successfully registered by Installer: Brian Thompson.",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xff4A4A68)),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      "2 days ago.",
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xffA4A4A4),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
          ],
        );
      },
    );
  }
}
