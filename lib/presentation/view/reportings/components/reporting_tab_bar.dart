import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:flutter/material.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/elios_tab_bar.dart';
import '../../../../navigation/route_name.dart';

class ReportingTabBar extends StatelessWidget {
  const ReportingTabBar({super.key, required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          EliosTabBar(
            tabController: tabController,
            tabs: [StringKeys.dailyReportText, StringKeys.monthlyReportText, StringKeys.annualReportText],
          ),
          const Spacer(),
          CustomButton(
            title: StringKeys.exportText,
            backgroundColor: AppColors.primary,
            borderRadius: 10,
            onTap: () {
              AppNavigation.pushNamed(RouteName.exportScreen);
            },
          ),
        ],
      ),
    );
  }
}
