import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/energy_flow_component.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/operating_data_component.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/plant_information.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/power_gen_overview.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/power_statistics_graph.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/to_from_grid_and_generator.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/weather_component.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_detail_tab_view/plant_detail_overview/components/yield_power_component.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PlantDetailOverview extends StatelessWidget {
  final String plantId;
  const PlantDetailOverview({super.key, required this.plantId});

  @override
  Widget build(BuildContext context) {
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
                height: context.height * 0.6, child: OperatingDataComponent()),
            SizedBox(
                height: context.height * 0.6, child: PowerStatisticsGraph()),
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
                      height: context.height * 0.6,
                      child: EnergyFlowComponent(plantId: plantId,)),
                ),
                SpaceW20(),
                Expanded(
                  child: Column(
                    children: [
                      SizedBox(
                          height: context.height * 0.6,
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
                height: context.height * 0.4, child: OperatingDataComponent()),
            Gap(10),
            PowerStatisticsGraph(),
            Gap(20),
          ],
        ),
      ),
    );
  }
}
