import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceYieldCapacityCard extends StatelessWidget {
  const   DeviceYieldCapacityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
      builder: (context, state) {
        final deviceOverview = state.deviceDetail?.deviceOverview;
        final todayYield = deviceOverview?.todayGeneration?.toStringAsFixed(2) ?? '0';
        final totalYield = deviceOverview?.totalGeneration?.toStringAsFixed(2) ?? '0';
        
        return EliosContainerLayout(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  children: [
                    EliosPngAsset(image: AppImages.powerGen, width: 30, height: 30),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                         StringKeys.todayYield,
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xffADADB4),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$todayYield kWh',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff4A4A68),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(),
                Row(
                  children: [
                    EliosPngAsset(image: AppImages.totalCapacity, width: 30, height: 30),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          StringKeys.todayYield,
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xffADADB4),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          totalYield != '0.00' ? '$totalYield kWh' : '0.00 kWh',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff4A4A68),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

