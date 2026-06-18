import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/media_widgets/show_image_widget.dart';
import 'package:flutter/material.dart';

class PlantInfoComponent extends StatelessWidget {
  final String plantName;
  final String datalogger;
  final String gridConnectionDate;
  final String plantType;
  final String capacityPerBlock;
  final String tariffType;
  final String tariffRate;
  final String plantImage;

  const PlantInfoComponent({
    super.key,
    required this.plantName,
    required this.datalogger,
    required this.gridConnectionDate,
    required this.plantType,
    required this.capacityPerBlock,
    required this.tariffType,
    required this.tariffRate,
    required this.plantImage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: AppColors.white,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  StringKeys.plantInfo,
                  style: AppStyles.subHeading(color: AppColors.themeTextDark2),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomCircularImage(
                  isBorder: false,
                  radius: 10,
                  height: 250,
                  width: 300,
                  path: plantImage,
                ),
                const SizedBox(width: 24),

                // Plant Details
                Expanded(
                  child: Column(
                    children: [
                      _buildInfoRow(
                          '${StringKeys.plantName}:', plantName, Colors.orange),
                      const SizedBox(height: 16),
                      // _buildInfoRow('Datalogger:', datalogger, Colors.orange),
                      // const SizedBox(height: 16),
                      _buildInfoRow('${StringKeys.gridConnectionDate}:',
                          gridConnectionDate, Colors.orange),
                      const SizedBox(height: 16),
                      _buildInfoRow(
                          '${StringKeys.plantType}:', plantType, Colors.orange),
                      const SizedBox(height: 16),
                      _buildInfoRow('${StringKeys.capacity}:', capacityPerBlock,
                          Colors.orange),
                    ],
                  ),
                ),

                // Column(
                //   children: [
                //     _buildTariffCard(
                //         StringKeys.tariffType, tariffType, Icons.energy_savings_leaf),
                //     const SizedBox(height: 16),
                //     _buildTariffCard(StringKeys.tariff, tariffRate, Icons.attach_money),
                //   ],
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, Color valueColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(label,
              style: AppStyles.body(color: AppColors.themeTextDark2)),
        ),
        Expanded(
          flex: 3,
          child:
              Text(value, style: AppStyles.body(color: AppColors.textPrimary)),
        ),
      ],
    );
  }

  Widget _buildTariffCard(String title, String value, IconData icon) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              icon,
              size: 24,
              color: Colors.blue[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppStyles.body2(),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppStyles.body(color: AppColors.themeTextDark2),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
