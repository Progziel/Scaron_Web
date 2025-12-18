import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceYieldComponent extends StatelessWidget {
  final String goodsId;
  
  const DeviceYieldComponent({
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
                   Text(
                   StringKeys.yieldPower,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4A4A68),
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
                Column(
                  children: [
                    _buildYieldCard(
                      'Today\'s Yield',
                      '${device?.todayYield ?? '0'} kWh',
                      Icons.wb_sunny,
                      Colors.amber,
                    ),
                    const SizedBox(height: 16),
                    _buildYieldCard(
                      StringKeys.totalYield,
                      '${device?.totalYield ?? '0'} kWh',
                      Icons.trending_up,
                      Colors.green,
                    ),
                    const SizedBox(height: 16),
                    _buildYieldCard(
                         StringKeys.currentPowerText,
                      '${device?.currentPower ?? '0'} kW',
                      Icons.flash_on,
                      Colors.orange,
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildYieldCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff4A4A68),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

