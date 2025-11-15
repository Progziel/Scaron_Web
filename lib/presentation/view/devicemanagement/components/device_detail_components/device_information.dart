import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceInformation extends StatelessWidget {
  final String goodsId;
  
  const DeviceInformation({
    super.key,
    required this.goodsId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
      builder: (context, state) {
        final device = state.deviceDetail;
        
        return Container(
          height: context.height * 0.75,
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
                       Text(
                        'Device Information',
                        style: AppStyles.subHeading()
                      ),
                    ],
                  ),
                  _buildStatusBadge(device?.status ?? 'N/A'),
                ],
              ),
              const SizedBox(height: 24),
              if (state.isLoading)
                const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                SizedBox(
                   height: context.height * 0.65,
                  child: Scrollbar(
                    thumbVisibility: true,
                    interactive: true,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildSection(
                            'Device Details',
                            [
                              _buildInfoRow('Device Name', device?.deviceName ?? 'N/A'),
                              _buildInfoRow('Serial Number', device?.sn ?? 'N/A'),
                              _buildInfoRow('Device Type', device?.deviceType ?? 'N/A'),
                              _buildInfoRow('Status', device?.status ?? 'N/A'),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _buildSection(
                            'Plant Information',
                            [
                              _buildInfoRow('Plant Name', device?.plantName ?? 'N/A'),
                              _buildInfoRow('Plant Type', device?.plantType ?? 'N/A'),
                              _buildInfoRow('Plant Region', device?.plantRegion ?? 'N/A'),
                              _buildInfoRow('Location', '${device?.plantLat ?? 'N/A'}, ${device?.plantLong ?? 'N/A'}'),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _buildSection(
                            'Customer Information',
                            [
                              _buildInfoRow('Customer Name', device?.customerName ?? 'N/A'),
                              _buildInfoRow('Email', device?.customerEmail ?? 'N/A'),
                              _buildInfoRow('Phone', device?.customerPhone ?? 'N/A'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: AppStyles.subHeading2()
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppStyles.body1()
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style:AppStyles.body1(color: AppColors.textBlack)
             
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    IconData icon;

    switch (status.toUpperCase()) {
      case 'ONLINE':
        bgColor = Colors.green.withOpacity(0.1);
        textColor = Colors.green;
        icon = Icons.check_circle;
        break;
      case 'OFFLINE':
        bgColor = Colors.red.withOpacity(0.1);
        textColor = Colors.red;
        icon = Icons.cancel;
        break;
      case 'MAINTENANCE':
        bgColor = Colors.orange.withOpacity(0.1);
        textColor = Colors.orange;
        icon = Icons.build_circle;
        break;
      default:
        bgColor = Colors.grey.withOpacity(0.1);
        textColor = Colors.grey;
        icon = Icons.help_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: textColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 4),
          Text(
            status,
            style: AppStyles.body2(color: textColor)
          ),
        ],
      ),
    );
  }
}

