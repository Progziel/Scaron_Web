import 'package:flutter/material.dart';
import 'components/plant_devi_tabview/plant_dev_view.dart';
import 'components/plant_devi_tabview/plan_dev_inv.dart';
class PlantDetailDevicesTabView extends StatelessWidget {
  const PlantDetailDevicesTabView({super.key, required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: tabController,
      children: const [
        PlantDetailDevicesInverterTabView(),
        PlantDetailDevicesBatteryTabView(),
      
        //sds
      ],
    );
  }
}
