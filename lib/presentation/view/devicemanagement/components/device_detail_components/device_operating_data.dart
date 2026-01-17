import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:elios_app/core/utils/date_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceOperatingData extends StatelessWidget {
  final String goodsId;

  const DeviceOperatingData({
    super.key,
    required this.goodsId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
      builder: (context, state) {
        final device = state.deviceDetail;

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 24,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        StringKeys.operatingDataText,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff4A4A68),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.update, size: 14, color: Colors.blue),
                        const SizedBox(width: 4),
                        Text(
                          StringKeys.realTime,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (state.isLoading)
                const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildLargeDataCard(
                          StringKeys.currentPowerText,
                          '${device?.deviceOverview?.currentPower?.toStringAsFixed(2) ?? '0'} kW',
                          Icons.flash_on,
                          Colors.orange.withOpacity(0.1),
                          Colors.orange,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildLargeDataCard(
                          StringKeys.todayYield,
                          '${device?.deviceOverview?.todayGeneration?.toStringAsFixed(2) ?? '0'} kWh',
                          Icons.wb_sunny,
                          Colors.blue.withOpacity(0.1),
                          Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildLargeDataCard(
                          StringKeys.totalText,
                          '${device?.deviceOverview?.totalGeneration?.toStringAsFixed(2) ?? '0'} kWh',
                          Icons.analytics,
                          Colors.green.withOpacity(0.1),
                          Colors.green,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildLargeDataCard(
                          StringKeys.generationTimeText,
                          DateHelpers.formatDuration(
                              device?.deviceOverview?.totalHours ?? 0),
                          Icons.access_time,
                          Colors.purple.withOpacity(0.1),
                          Colors.purple,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLargeDataCard(String label, String value, IconData icon,
      Color bgColor, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 32),
          const Spacer(),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: iconColor,
            ),
          ),
        ],
      ),
    );
  }
}
