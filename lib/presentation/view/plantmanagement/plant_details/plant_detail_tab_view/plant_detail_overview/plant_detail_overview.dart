import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_detail/plant_detail_cubit.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/energy_flow_component.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/operating_data_component.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/plant_information.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/power_gen_overview.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/power_statistics_graph.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/weather_component.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/yield_power_component.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../../logic/plant_management/plant_detail/plant_detail_state.dart';
import '../../../../../logic/plant_management/plant_graph/plant_graph_cubit.dart';
import '../../../../../logic/plant_management/plant_graph/plant_graph_state.dart';
import '../../../plant_graph/plant_graph_view.dart';

class PlantDetailOverview extends StatelessWidget {
  final String plantId;
  final String email;
  final String autoId;
  const PlantDetailOverview({super.key, required this.plantId, required this.email, required this.autoId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantDetailCubit, PlantDetailState>(
      builder: (context,state) {
        return EliosResponsiveness(
          mobile: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: context.height * 0.4, child: PowerGenOverview()),
                SizedBox(
                  height: context.height * 0.4,
                  child: Row(
                    children: [
                      YieldPowerComponent(),
                      WeatherComponent(),
                    ],
                  ),
                ),
                SizedBox(
                    height: context.height * 0.4, child: EnergyFlowComponent(plantId: plantId,)),
                
                SizedBox(height: context.height * 0.6, child: PlantInformation()),
                // SizedBox(
                //     height: context.height * 0.4, child: ToFromGridAndGenerator()),
                 SizedBox(
                      height: 650,
                      width: double.maxFinite,
                      child: BlocBuilder<PlantGraphCubit, PlantGraphState>(
                        builder: (context, state) {
                          return PlantOverViewGraph(
                            memberId: email,
                            autoGroupId: autoId,
                     
                            updateSelectedTab: (index) {},
                            isSelectedTab: (index) {
                              if (state is PlantOverviewLoaded) {
                                const periods = ['day', 'month', 'year'];
                                return periods[index] ==
                                    state.selectedTimePeriod.toLowerCase();
                              }
                              return index == 0;
                            },
                          );
                        },
                      ),
                    ),
                // SizedBox(
                //     height: context.height * 0.6, child: OperatingDataComponent()),
                // SizedBox(
                //     height: context.height * 0.6, child: PowerStatisticsGraph()),
              ],
            ),
          ),
          desktop: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  spacing: 12,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PowerGenOverview(),
                    YieldPowerComponent(),
                    WeatherComponent(),
                  ],
                ),
                Gap(10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SizedBox(
                          height: context.height * 0.8,
                          child: EnergyFlowComponent(plantId: plantId,)),
                    ),
                    SpaceW20(),
                    Expanded(
                      child: Column(
                        children: [
                          SizedBox(
                              height: context.height * 0.8,
                              child: PlantInformation()),
                          // SizedBox(
                          //     height: context.height * 0.1,
                          //     child: ToFromGridAndGenerator()),
                        ],
                      ),
                    )
                  ],
                ),
                Gap(10),
                 SizedBox(
                      height: 700,
                      width: double.maxFinite,
                      child: BlocBuilder<PlantGraphCubit, PlantGraphState>(
                        builder: (context, state) {
                          return PlantOverViewGraph(
                            memberId: email,
                            autoGroupId: autoId,
                     
                            updateSelectedTab: (index) {},
                            isSelectedTab: (index) {
                              if (state is PlantOverviewLoaded) {
                                const periods = ['day', 'month', 'year'];
                                return periods[index] ==
                                    state.selectedTimePeriod.toLowerCase();
                              }
                              return index == 0;
                            },
                          );
                        },
                      ),
                    ),
                // SizedBox(
                //     height: context.height * 0.4, child: OperatingDataComponent()),
                // Gap(10),
                // PowerStatisticsGraph(),
                // Gap(20),
              ],
            ),
          ),
        );
      }
    );
  }
}
