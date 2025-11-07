import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/elios_tab_bar.dart';

import '../../../logic/reporting/reportingcubit.dart';
import '../../../logic/reporting/reportingstate.dart';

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
            tabs: [
              StringKeys.dailyReportText,
              StringKeys.monthlyReportText,
              StringKeys.annualReportText
            ],
          ),
          const Spacer(),
          BlocBuilder<ReportingCubit, ReportingState>(
              builder: (context, state) {
            return CustomButton(
              height: 50,
              width: 200,
              title: StringKeys.exportText,
              isLoading: state.isExporting,
              isPrimaryLoader: false,
              backgroundColor: AppColors.primary,
              onTap: () {
                if (state.selectedSN == null) {
                  showCustomSnackbar(context: context, message: StringKeys.pleaseSelectADevice);
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   const SnackBar(content: Text('Please select a device')),
                  // );
                  return;
                }

                context.read<ReportingCubit>().exportDeviceReport(context);
              },
            );
          }),
        ],
      ),
    );
  }
}
