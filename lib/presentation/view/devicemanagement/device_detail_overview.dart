import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_detail_shimmer.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_energy_flow.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_information.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_operating_data.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_statistics_graph.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_yield_capacity_card.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_weather_component.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../logic/device_detail/device_graph/battery_graph_cubit.dart';
import '../../logic/device_detail/device_graph/device_graph_cubit.dart';
import 'device_graph/battery_graph_view.dart' show DeviceBatteryGraphCard;
import 'device_graph/device_graph_view.dart';

class DeviceDetailOverview extends StatelessWidget {
  final String goodsId;
  final String email;
  
  const  DeviceDetailOverview({
    super.key,
    required this.goodsId,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => DeviceDetailCubit(goodsId: goodsId, email: email)
        ..getDeviceDetailByGoodsId(goodsId),),
        BlocProvider(create: (context)=> DeviceGraphCubit(goodsId: goodsId, email: email)),
        BlocProvider(create: (context)=> DeviceBatteryGraphCubit(sn: goodsId, ))
        ],

      child: BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
        builder: (context, state) {
          if (state.isLoading) {
            return EliosResponsiveness(
              mobile: const DeviceDetailMobileShimmer(),
              desktop: const DeviceDetailShimmer(),
            );
          }

          return EliosResponsiveness(
            mobile: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
           
            
              SizedBox(
                height: 400,
                child: const 
                SingleChildScrollView(
                  child: Column(
                    children: [
                      DeviceEnergyFlow(isMobile: true,),
                    ],
                  ),
                ),
                
              ),
              const SizedBox(height: 16),
              // Device Information
              SizedBox(
                height: context.height * 0.8,
                child: DeviceInformation(goodsId: goodsId),
              ),
              const SizedBox(height: 16),
              // Operating Data
              SizedBox(
                height: context.height * 0.6,
                child: DeviceOperatingData(goodsId: goodsId),
              ),
              const SizedBox(height: 16),
              // Statistics Graph
              SizedBox(
                height: context.height * 0.6,
                child: DeviceStatisticsGraph(goodsId: goodsId),
              ),
            ],
          ),
        ),
        desktop: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Top Row - Power Generation, Revenue, Yield/Capacity, Weather

              // Energy Flow & Device Information
              Wrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  SizedBox(
                    height: 800,
                    width: 800,
                    child: const DeviceEnergyFlow(isMobile: false,),
                  ),
                 
                  SizedBox(
                    height: 800,
                        width: 800,
                    child: DeviceInformation(goodsId: goodsId),
                  ),
                ],
              ),
              const Gap(20),
              // Operating Data
                 state.deviceDetail?.deviceType == 'INVERTER'
                      ? DeviceGraphCard()
                      : DeviceBatteryGraphCard(sn: goodsId),
          
              const Gap(20),
            ],
          ),
        ),
          );
        },
      ),
    );
  }
}

