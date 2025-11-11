import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_cubit.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_state.dart';
import 'package:elios_app/presentation/logic/activity_analytics/activity_analytics_cubit.dart';
import 'package:elios_app/presentation/logic/states_activity/states_activity_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../core/widgets/elios_responsiveness.dart';
import '../../../initializer.dart';
import 'components/activity_overtime.dart';
import 'components/states_activity.dart';
import 'components/activity_log_table.dart';
import 'package:elios_app/presentation/view/dashboard/components/dashboard_activity_screen.dart';

class ActivityLogs extends StatelessWidget {
  const ActivityLogs({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ActivityLogCubit>(
          create: (context) => sl<ActivityLogCubit>(),
        ),
        BlocProvider<ActivityAnalyticsCubit>(
          create: (context) => sl<ActivityAnalyticsCubit>(),
        ),
        BlocProvider<StatesActivityCubit>(
          create: (context) => sl<StatesActivityCubit>(),
        ),
      ],
      child: BlocBuilder<ActivityLogCubit, ActivityLogState>(
        builder: (context, state) {
          return EliosResponsiveness(
            mobile: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: context.height * 0.4,
                    child: ActivityOverTimeChart(),
                  ),
                  const Gap(10),
                  SizedBox(
                    height: context.height * 0.4,
                    child: StatesActivityChart(),
                  ),
                  const Gap(10),
                  SizedBox(
                    height: context.height * 0.6,
                    child: ActivityLogTable(),
                  ),
                ],
              ),
            ),
            desktop:
              SingleChildScrollView(    child:
            
            Column(
                  children: [
                SizedBox(
                  height: context.height * 0.5,
                    child:  Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: ActivityOverTimeChart(),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: StatesActivityChart(),
                              ),
                            ),
                          ),
                        ],
                                  )),
                   
                    const Gap(16),
                  SizedBox(
                         height: context.height * 1.1,
                    child:  DashboardActivityScreen(
                        showViewBn: false,
                        showFilters: true,
                    
                    ),
                    )
               
                  ],
                )));
              },
            ),
          );
    
  }
}
