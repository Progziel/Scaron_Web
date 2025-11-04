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
    // Check if DeviceDetailCubit already exists in the context
    try {
      BlocProvider.of<DeviceDetailCubit>(context, listen: false);
      // If cubit exists, just use it
      return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
        builder: (context, state) {
          return _buildContent(context, state);
        },
      );
    } catch (e) {
      // If cubit doesn't exist, create a new one
      return BlocProvider(
        create: (context) => DeviceDetailCubit(goodsId: goodsId, email: email)
          ..getDeviceDetailByGoodsId(goodsId),
        child: BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
          builder: (context, state) {
            return _buildContent(context, state);
          },
        ),
      );
    }
  }

  Widget _buildContent(BuildContext context, DeviceDetailState state) {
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
            // Second Row - Yield/Capacity & Weather
            SizedBox(
              height: 200,
              child: Row(
                children: [
                  Expanded(child: const DeviceYieldCapacityCard()),
                  const SizedBox(width: 12),
                  Expanded(
                      child: const DeviceWeatherComponent(useExpanded: false)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Energy Flow
            SizedBox(
              height: 400,
              child: const SingleChildScrollView(
                child: Column(
                  children: [
                    DeviceEnergyFlow(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Device Information
            SizedBox(
              height: context.height * 0.6,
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
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SizedBox(
                    height: 600,
                    child: const DeviceEnergyFlow(),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: SizedBox(
                    height: 600,
                    child: DeviceInformation(goodsId: goodsId),
                  ),
                ),
              ],
            ),
            const Gap(20),
            // Operating Data
            SizedBox(
              height: 250,
              child: DeviceOperatingData(goodsId: goodsId),
            ),
            const Gap(20),
            // Statistics Graph
            SizedBox(
              height: 400,
              child: DeviceStatisticsGraph(goodsId: goodsId),
            ),
            const Gap(20),
          ],
        ),
      ),
    );
  }
}
