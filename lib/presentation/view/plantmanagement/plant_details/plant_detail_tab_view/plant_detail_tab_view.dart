import 'package:elios_app/core/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/elios_responsiveness.dart';
import '../../../../logic/plant_management/plant_detail/plant_detail_cubit.dart';
import '../../../../logic/plant_management/plant_flow_diagram/plant_flow_cubit.dart';
import 'plant_detail_alerts/plant_detail_alerts.dart';
import 'plant_detail_devices/plant_detail_devices.dart';
import 'plant_detail_info/plant_detail_info.dart';
import 'plant_detail_overview/plant_detail_overview.dart';

class PlantDetailTabView extends StatelessWidget {
      final String plantName;
  final String autoId;
  final String email;
  final String sign;
  final String plantId;
  const PlantDetailTabView({super.key, 
   required this.plantName,
    required this.autoId,
    required this.email,
    required this.sign,
    required this.plantId,
  required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_)=> PlantDetailCubit(id: plantName)),
        BlocProvider(create: (_)=> PlantFlowCubit())
      ],
      child: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          controller: tabController,
          children: [
            EliosResponsiveness(
              mobile: SizedBox(
                height: context.height * 0.8,
                child: PlantDetailOverview(plantId: plantId,),
              ),
              desktop: PlantDetailOverview(plantId: plantId,),
            ),
            EliosResponsiveness(
              mobile: SizedBox(
                height: context.height * 0.8,
                child: PlantDetailInfo(),
              ),
              desktop: PlantDetailInfo(),
            ),
            EliosResponsiveness(
              mobile: SizedBox(
                height: context.height * 0.8,
                child: PlantDetailDevices(),
              ),
              desktop: PlantDetailDevices(),
            ),
            EliosResponsiveness(
              mobile: SizedBox(
                height: context.height * 0.8,
                child: PlantDetailAlerts(),
              ),
              desktop: PlantDetailAlerts(),
            ),
          ]),
    );
  }
}
