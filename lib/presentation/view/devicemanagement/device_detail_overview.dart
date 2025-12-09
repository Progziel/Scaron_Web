import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_detail_shimmer.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_energy_flow.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_detail_components/device_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../logic/device_detail/device_generator/device_generator_cubit.dart';
import '../../logic/device_detail/device_graph/battery_graph_cubit.dart';
import '../../logic/device_detail/device_graph/device_graph_cubit.dart';
import 'device_graph/battery_graph_view.dart' show DeviceBatteryGraphCard;
import 'device_graph/device_graph_view.dart';

class DeviceDetailOverview extends StatelessWidget {
  final String goodsId;
  final String email;

  const DeviceDetailOverview({
    super.key,
    required this.goodsId,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=> DeviceGraphCubit(goodsId: goodsId, email: email)),
        BlocProvider(create: (context)=> DeviceBatteryGraphCubit(sn: goodsId, )),
        BlocProvider(create: (context)=> DeviceGeneratorCubit( goodsId: goodsId, email: email, ))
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
              // Device Information
              DeviceInformation(goodsId: goodsId, email: email),
              const SizedBox(height: 16),
              // Energy Flow Diagram
              SizedBox(
                height: 400,
                child:  
                SingleChildScrollView(
                  child: Column(
                    children: [
                      DeviceEnergyFlow(isMobile: true,goodIds: goodsId,email: email,),
                    ],
                  ),
                ),
                
              ),
              const SizedBox(height: 16),
              // Operating Data
              SizedBox(
                height: context.height * 0.6,
                child:     state.deviceDetail?.deviceType == 'INVERTER'
                      ? DeviceGraphCard()
                      : DeviceBatteryGraphCard(sn: goodsId),
              ),
            
            ],
          ),
        ),
        desktop: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Device Information - Full Width
              DeviceInformation(goodsId: goodsId, email: email),
              const Gap(20),
              // Energy Flow - Full Width
              SizedBox(
                height: context.height * 0.8,
                child: DeviceEnergyFlow(isMobile: false, goodIds: goodsId, email: email),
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
