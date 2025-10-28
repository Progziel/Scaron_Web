import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_cubit.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../core/widgets/elios_responsiveness.dart';
import 'components/activity_overtime.dart';
import 'components/states_activity.dart';
import 'components/activity_log_table.dart';

class ActivityLogs extends StatelessWidget {
  const ActivityLogs({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityLogCubit, ActivityLogState>(
      builder: (context, state) {
        return EliosResponsiveness(
          mobile: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: context.height * 0.6,
                  child: ActivityOverTimeChart(),
                ),
                const Gap(10),
                SizedBox(
                  height: context.height * 0.6,
                  child: StatesActivityChart(),
                ),
                const Gap(10),
                SizedBox(
                  height: context.height * 0.8,
                  child: ActivityLogTable(),
                ),
              ],
            ),
          ),
          desktop: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: ActivityOverTimeChart(),
                  ),
                  const Gap(16),
                  Expanded(
                    child: StatesActivityChart(),
                  ),
                ],
              ),
              const Gap(16),
              // Use SizedBox with fixed height instead of Expanded
              SizedBox(
                height: 500, // Fixed height to prevent constraint issues
                child: ActivityLogTable(),
              ),
            ],
          ),
        );
      },
    );
  }
}