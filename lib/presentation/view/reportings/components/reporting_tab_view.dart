import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/reporting/reportingcubit.dart';
import 'package:elios_app/presentation/logic/reporting/reportingstate.dart' show ReportingState;
import 'package:elios_app/presentation/view/reportings/components/reports_table/daily_report_table.dart';
import 'package:elios_app/presentation/view/reportings/components/reports_table/annual_report_table.dart';
import 'package:elios_app/presentation/view/reportings/components/reports_table/monthly_report_table.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReportingTabView extends StatefulWidget {
  const ReportingTabView({super.key, required this.tabController});
  final TabController tabController;

  @override
  State<ReportingTabView> createState() => _ReportingTabViewState();
}

class _ReportingTabViewState extends State<ReportingTabView> {
  @override
  void initState() {
    super.initState();
    context.read<ReportingCubit>().refreshReports();
  }

  @override 
  Widget build(BuildContext context) {
    return BlocBuilder<ReportingCubit, ReportingState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.error != null) {
          return Center(child: Text("${StringKeys.errorText}: ${state.error}"));
        }

        return TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          controller: widget.tabController,
          children: [
            /// Daily Reports
            EliosResponsiveness(
              mobile: SizedBox(
                height: context.height * 0.8,
                child: DailyReportTable(data: state.dailyReports ),
              ),
              desktop: DailyReportTable(data: state.dailyReports ),
            ),

            /// Monthly Reports
            EliosResponsiveness(
              mobile: SizedBox(
                height: context.height * 0.8,
                child: MonthlyReportTable(data: state.monthlyReports ),
              ),
              desktop: MonthlyReportTable(data: state.monthlyReports ),
            ),

            /// Annual Reports
            EliosResponsiveness(
              mobile: SizedBox(
                height: context.height * 0.8,
                child: AnnualReportTable(data: state.annualReports),
              ),
              desktop: AnnualReportTable(data: state.annualReports),
            ),
          ],
        );
      },
    );
  }
}
