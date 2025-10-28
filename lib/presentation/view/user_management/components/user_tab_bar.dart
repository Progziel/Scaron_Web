
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:flutter/material.dart';

class UserTabBar extends StatelessWidget {
  const UserTabBar({super.key, required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return TabBar(
      labelStyle: const TextStyle(
        fontSize: 22,
      ),
      controller: tabController,
      isScrollable: true,
      tabAlignment: TabAlignment.start, 
      labelColor: AppColors.primary,
      unselectedLabelColor: AppColors.grey,
      dividerColor: AppColors.transparent,
      indicatorSize: TabBarIndicatorSize.tab,
      indicatorColor: AppColors.primary,
      labelPadding: const EdgeInsets.symmetric(horizontal: 50.0), 
      tabs: const [
        Tab(text: "Edit Account"),
            Tab(text: "Access & Permission"),
        Tab(text: "Security"),
      
      ],
    );
  }
}