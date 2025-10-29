import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/value_box.dart';
import 'package:elios_app/presentation/logic/dashboard/dashboard_cubit.dart' show DashboardCubit;
import 'package:elios_app/presentation/logic/plant_management/plant_cubit.dart';
import 'package:elios_app/presentation/view/dashboard/components/dashboard_activity_screen.dart';
import 'package:elios_app/presentation/view/dashboard/components/dashboard_plant_list.dart';
import 'package:elios_app/presentation/view/dashboard/components/dashboard_user_overview_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:gap/gap.dart';
import '../../../core/styles/app_images.dart';
import '../../logic/dashboard/dashboard_state.dart';
import 'components/dashboard_alerts_overview_section.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DashboardCubit>(
          create: (context) => DashboardCubit(),
        ),
        BlocProvider<PlantListCubit>(
          create: (context) => PlantListCubit(),
        ),
      ],
      child: Builder(builder: (context) {
        return BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            return EliosResponsiveness(
              mobile: SingleChildScrollView(
                child: Column(
                  spacing: 10,
                  children: [
                    // Main KPI Cards
                    ValueBox(
                      image: AppImages.totalPlant,
                      title: StringKeys.totalPlantstext,
                      value: state.dashboardCount?.totalPlant.toString() ?? "0",
                    ),
                    ValueBox(
                        image: AppImages.totalUsers,
                        title: StringKeys.totalUser,
                        value: state.dashboardCount?.userCount.toString() ?? "0"),
                    ValueBox(
                        image: AppImages.totalRevenue,
                        title: "Total Revenue",
                        value: "\$145,457"), // This field is not in API response
                    ValueBox(
                        image: AppImages.totalCapacity,
                        title: "Total Capacity",
                        value: "${state.dashboardCount?.totalCapacity.toString() ?? "0"} kW"),
                    SizedBox(
                        height: context.height * 0.6,
                        child: DashboardActivityScreen()),
                    // Removed fixed height for DashboardUserOverviewSection
                    DashboardUserOverviewSection(),
                    SizedBox(
                        height: context.height * 0.5,
                        child: DashboardAlertsOverviewSection()),
                    SizedBox(
                        height: context.height * 0.8,
                        child: DashboardPlantList()),
                  ],
                ),
              ),
              desktop: SingleChildScrollView(
                child: Column(
                  children: [
                    // Main KPI Cards
                    Row(
                      spacing: 10,
                      children: [
                        Expanded(
                          child: ValueBox(
                              image: AppImages.totalPlant,
                              title: "Total Plant",
                              value: state.dashboardCount?.totalPlant.toString() ?? "0"),
                        ),
                        Expanded(
                          child: ValueBox(
                              image: AppImages.totalGen,
                             title: StringKeys.totalUser,
                              value: state.dashboardCount?.userCount.toString() ?? "0"),
                        ),
                        Expanded(
                          child: ValueBox(
                              image: AppImages.totalRevenue,
                              title: "Total Revenue",
                              value: "\$145,457"), // This field is not in API response
                        ),
                        Expanded(
                          child: ValueBox(
                              image: AppImages.totalCapacity,
                              title: "Total Capacity",
                              value: "${state.dashboardCount?.totalCapacity.toString() ?? "0"} kW"),
                        ),
                      ],
                    ),
                    Gap(22),
                    SizedBox(
                      height: context.height * 0.6,
                      child: Row(
                        spacing: 10,
                        children: [
                          Expanded(child: DashboardActivityScreen()),
                          Expanded(
                              child: Column(
                            spacing: 10,
                            children: [
                              Expanded(child: DashboardAlertsOverviewSection()),
                              Expanded(
                                child: DashboardUserOverviewSection(),
                              ),
                            ],
                          )),
                        ],
                      ),
                    ),
                    Gap(10),
                    SizedBox(
                      height: context.height * 0.6,
                      child: DashboardPlantList(),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}