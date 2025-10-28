import 'package:flutter/material.dart';
import 'components/plant_detail_devices_battery_tab_view.dart';
import 'components/plant_detail_devices_datalogger_tab_view.dart';
import 'components/plant_detail_devices_inverter_tab_view.dart';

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
        PlantDetailDevicesDataloggerTabView(),
        //sds
      ],
    );
  }
}
