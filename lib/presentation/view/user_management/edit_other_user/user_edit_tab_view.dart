
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:flutter/material.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../components/edit_account_tab_web.dart';
import 'tabs/access_permission_tab_web.dart';
import 'tabs/security_tab_web.dart';

class UserEditTabView extends StatelessWidget {
  final String userId;
  final String userRole;
  const UserEditTabView({
    super.key,
    required this.userId,
    required this.userRole,
  });

  @override
  Widget build(BuildContext context) {
    final tabController = DefaultTabController.of(context);
    final isCustomer = userRole == 'CUSTOMER';

    return EliosCommonCard(
      child: Column(
        children: [
          TabBar(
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
            tabs: isCustomer
                ? const [
                    Tab(text: 'Edit Account'),
                    Tab(text: 'Security'),
                  ]
                : const [
                    Tab(text: 'Edit Account'),
                    Tab(text: 'Access & Permission'),
                    Tab(text: 'Security'),
                  ],
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: isCustomer
                  ? [
                      EditAccountTabWeb(),
                      SecurityTabWeb(userId: userId),
                    ]
                  : [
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