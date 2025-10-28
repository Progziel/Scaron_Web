import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:flutter/material.dart';

class PlantInfoComponent extends StatelessWidget {
  final String plantName;
  final String datalogger;
  final String gridConnectionDate;
  final String plantType;
  final String capacityPerBlock;
  final String tariffType;
  final String tariffRate;

  const PlantInfoComponent({
    super.key,
    required this.plantName,
    required this.datalogger,
    required this.gridConnectionDate,
    required this.plantType,
    required this.capacityPerBlock,
    required this.tariffType,
    required this.tariffRate,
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
                const Text(
                  'Plant Info',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Icon(
                  Icons.more_vert,
                  color: Colors.grey[600],
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Icon(
                    Icons.image_outlined,
                    size: 40,
                    color: Colors.grey[400],
                  ),
                ),
                const SizedBox(width: 24),

                // Plant Details
                Expanded(
                  child: Column(
                    children: [
                      _buildInfoRow('Plant Name:', plantName, Colors.orange),
                      const SizedBox(height: 16),
                      _buildInfoRow('Datalogger:', datalogger, Colors.orange),
                      const SizedBox(height: 16),
                      _buildInfoRow('Grid connection date:', gridConnectionDate,
                          Colors.orange),
                      const SizedBox(height: 16),
                      _buildInfoRow('Plant Type:', plantType, Colors.orange),
                      const SizedBox(height: 16),
                      _buildInfoRow('Capacity per Block:', capacityPerBlock,
                          Colors.orange),
                    ],
                  ),
                ),

                Column(
                  children: [
                    _buildTariffCard(
                        'Tariff Type', tariffType, Icons.energy_savings_leaf),
                    const SizedBox(height: 16),
                    _buildTariffCard('Tariff', tariffRate, Icons.attach_money),
                  ],
                ),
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
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: valueColor,
              fontWeight: FontWeight.w500,
            ),
          ),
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
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
