import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceRevenueCard extends StatelessWidget {
  const DeviceRevenueCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
      builder: (context, state) {
        final deviceOverview = state.deviceDetail?.deviceOverview;
        // Calculate revenue based on total yield
        // Assuming 1 kWh = $0.12 (you can adjust this rate)
        final totalYield = deviceOverview?.totalGeneration ?? 0.0;
        final revenue = totalYield * 0.12;
        
        return EliosContainerLayout(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      StringKeys.revenue,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff4A4A68),
                      ),
                    ),
                    EliosPngAsset(image: AppImages.revenue, width: 35, height: 35),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 12, color: Colors.orange),
                    const SizedBox(width: 4),
                    const Text(
                           StringKeys.daysText,
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xffADADB4),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  '\$${revenue.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff4A4A68),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

