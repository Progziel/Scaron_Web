import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/presentation/view/alerts/components/alerts_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_cubit.dart';
import 'components/alerts_overview_section.dart';
import 'components/alerts_table.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DashboardAlertCubit>(
        create: (context) => DashboardAlertCubit(),
        child: EliosResponsiveness(
          mobile: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: context.height * 0.6, child: AlertsSummary()),
                SizedBox(
                    height: context.height * 0.6,
                    child: AlertsOverviewSection()),
                SizedBox(
                    height: context.height * 0.6, child: const AlertsTable()),
              ],
            ),
          ),
          desktop: Column(
            spacing: 10,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Expanded(
                      child: SizedBox(
                          height: context.height * 0.5,
                          child: AlertsSummary())),
                  Expanded(
                      child: SizedBox(
                          height: context.height * 0.5,
                          child: AlertsOverviewSection())),
                ],
              ),
              Expanded(child: const AlertsTable()),
            ],
          ),
        ));
  }
}
