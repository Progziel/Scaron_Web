
import 'package:elios_app/presentation/view/user_management/access_permission.dart';
import 'package:elios_app/presentation/view/user_management/components/editaccountscreen.dart';
import 'package:elios_app/presentation/view/user_management/components/security_screen.dart';
import 'package:flutter/material.dart';

class UserTabView extends StatelessWidget {
  const UserTabView({super.key, required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: tabController,
      children: [
        EditAccountScreen(),
        AccessPermission(),
         SecurityScreen(),
      ],
    );
  }
}