import 'package:elios_app/presentation/view/home/components/app_bar/elios_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/utils/extension.dart';
import '../../../core/styles/theme/app_color.dart';
import '../../logic/home/side_panel/side_panel_cubit.dart';
import '../../logic/notifications/notification_cubit.dart';
import '../../logic/upload_images/upload_images_cubit.dart';
import '../../logic/settings/user_profile/user_cubit.dart';
import 'components/side_panel/side_panel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = context.isSmallerThanDesktop;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SidePanelCubit()),
        BlocProvider(create: (context) => NotificationCubit()),
        BlocProvider(create: (context) => UploadImageCubit()),
        BlocProvider(
          create: (context) => UserProfileCubit(
            uploadImageCubit: context.read<UploadImageCubit>(),
          )..init(),
        ),
      ],
      child: Builder(builder: (context) {
        return Scaffold(
          backgroundColor: AppColors.bgColor,
          appBar: isSmallScreen
              ? AppBar(
                  shadowColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  backgroundColor: Colors.white,
                  elevation: 0,
                  leading: Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  title: const EliosAppBar(),
                )
              : null,
          drawer: isSmallScreen ? Drawer(child: SidePanel()) : null,
          body: Row(
            children: [
              if (!isSmallScreen) SidePanel(),
              Expanded(
                child: Column(
                  children: [
                    if (!isSmallScreen) const EliosAppBar(),
                    Expanded(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: child,
                    )),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
      // )
    );
  }
}
