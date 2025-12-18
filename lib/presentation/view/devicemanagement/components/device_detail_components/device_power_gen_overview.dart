import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DevicePowerGenOverview extends StatelessWidget {
  final String goodsId;
  
  const DevicePowerGenOverview({
    super.key,
    required this.goodsId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
      builder: (context, state) {
        final device = state.deviceDetail;
        
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 24,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      device?.deviceName ?? StringKeys.deviceOverviewText,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff4A4A68),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getStatusColor(device?.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      device?.status ??  StringKeys.unKnown,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _getStatusColor(device?.status),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (state.isLoading)
                const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.errorMessage != null)
                SizedBox(
                  height: 200,
                  child: Center(
                    child: Text(
                      state.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                )
              else
                Column(
                  children: [
                    _buildPowerMetric(
                       StringKeys.currentPowerText,
                      '${device?.currentPower ?? '0'} kW',
                      Icons.flash_on,
                      Colors.orange,
                    ),
                    const SizedBox(height: 8),
                    _buildPowerMetric(
                      StringKeys.todayYield,
                      '${device?.todayYield ?? '0'} kWh',
                      Icons.wb_sunny,
                      Colors.blue,
                    ),
                    const SizedBox(height: 8),
                    _buildPowerMetric(
                    StringKeys. totalYield,
                      '${device?.totalYield ?? '0'} kWh',
                      Icons.analytics,
                      Colors.green,
                    ),
                    const SizedBox(height: 8),
                    _buildPowerMetric(
                        StringKeys. generationTimeText,
                      '${device?.generationTime ?? '0'} hrs',
                      Icons.access_time,
                      Colors.purple,
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPowerMetric(String label, String value, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xff4A4A68),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'online':
        return Colors.green;
      case 'offline':
        return Colors.grey;
      case 'fault':
      case 'faults':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

