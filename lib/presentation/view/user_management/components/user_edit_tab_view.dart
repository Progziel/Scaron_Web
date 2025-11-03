
import 'package:flutter/material.dart';
import 'edit_account_tab_web.dart';
import 'access_permission_tab_web.dart';
import 'security_tab_web.dart';

class UserEditTabView extends StatelessWidget {
  final String userId;
  const UserEditTabView({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final tabController = DefaultTabController.of(context);
    return Expanded(
      child: Column(
        children: [
          TabBar(
            controller: tabController,
            tabs: const [
              Tab(text: 'Edit Account'),
              Tab(text: 'Access & Permission'),
              Tab(text: 'Security'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                EditAccountTabWeb(),
                AccessPermissionTabWeb(),
                SecurityTabWeb(userId: userId),
              ],
            ),
          ),
        ],
      ),
    );
  }
}