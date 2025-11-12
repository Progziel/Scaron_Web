
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/initializer.dart';
import 'package:flutter/material.dart';

import '../../../../data/models/user_model/user_model.dart';

class SettingsTabBar extends StatelessWidget {
  const SettingsTabBar({super.key, required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return TabBar(
      labelStyle: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
      controller: tabController,
      isScrollable: true,
      tabAlignment: TabAlignment.start, 
      labelColor: AppColors.primary,
      unselectedLabelColor: AppColors.grey,
      dividerColor: AppColors.transparent,
      indicatorSize: TabBarIndicatorSize.tab,
      indicatorColor: AppColors.primary,
      unselectedLabelStyle: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
      labelPadding: const EdgeInsets.symmetric(horizontal: 50.0),
      tabs:  [
        Tab(text: "Profile"),
        Tab(text: "Security"),
        Tab(text: "Notification Preferences"),
         if (localStorage.getUser()?.role == UserRole.admin)
        Tab(text: "Device Firmware Upgrade"),
      ],
    );
  }
}
