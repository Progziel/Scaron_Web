import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:flutter/material.dart';

import '../../../../../../../../../core/styles/theme/app_color.dart';
import '../../../../../../../../../core/widgets/elios_container_layout.dart';

class OperatingDataComponent extends StatelessWidget {
  const OperatingDataComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return EliosContainerLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                StringKeys.operatingData,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff4A4A68),
                ),
              ),
              const Spacer(),
              EliosDropdown<String>(
                width: 200,
                items: [
                  StringKeys.today, 
                  StringKeys.thisWeek, 
                  StringKeys.thisMonth, 
                  StringKeys.thisYear,
                ],
                onItemSelected: (item) {},
                getLabel: (label) => label,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Main Content Row
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gauge Chart Section
                Expanded(
                  flex: 2,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Gauge Chart
                        SizedBox(
                          height: 200,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Gauge Background
                              SizedBox(
                                width: 160,
                                height: 160,
                                child: CircularProgressIndicator(
                                  value: 0.72, // 72% consumption
                                  strokeWidth: 12,
                                  backgroundColor: Colors.grey.shade300,
                                  valueColor: const AlwaysStoppedAnimation<Color>(
                                    Color(0xffFF0080),
                                  ),
                                ),
                              ),
                              // Center Content
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    StringKeys.pv,
                                    style: const TextStyle(
                                      color: Color(0xff4A4A68),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    "4.9kWh",
                                    style: TextStyle(
                                      color: Colors.orange[300],
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Legend
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildLegendItem(
                                StringKeys.consumption, 
                                const Color(0xffFF0080),
                                "72%"),
                            const SizedBox(width: 20),
                            _buildLegendItem(
                                StringKeys.pvToGrid, 
                                Colors.grey.shade400,
                                "28%"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 32),
                if (!context.isSmallerThanDesktop)
                  // Data Grid Section
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        // First Row
                        Row(
                          children: [
                            _buildDataCard(
                                StringKeys.dailyYield,
                                "5kWh",
                                AppColors.primary),
                            const SizedBox(width: 16),
                            _buildDataCard(
                                StringKeys.dailyCharged,
                                "0kWh",
                                Colors.grey.shade600),
                            const SizedBox(width: 16),
                            _buildDataCard(
                                StringKeys.dailyGridLoad,
                                "0kWh",
                                Colors.grey.shade600),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Second Row
                        Row(
                          children: [
                            _buildDataCard(
                                StringKeys.dailyImported, 
                                "21.53kWh",
                                AppColors.primary),
                            const SizedBox(width: 16),
                            _buildDataCard(
                                StringKeys.dailyExported,
                                "0kWh",
                                Colors.grey.shade600),
                            const SizedBox(width: 16),
                            _buildDataCard(
                                StringKeys.dailyBackupLoad, 
                                "7.2kWh",
                                AppColors.primary),
                          ],
                        ),
                      ],
                    ),
                  ),

                const SizedBox(width: 32),

                if (!context.isSmallerThanDesktop)
                  // Right Column
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        // First Row
                        Row(
                          children: [
                            _buildDataCard(
                                StringKeys.generator, 
                                "3kWh",
                                AppColors.primary),
                            const SizedBox(width: 16),
                            _buildDataCard(
                                StringKeys.frequency, 
                                "60.0 Hz",
                                Colors.grey.shade600),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Second Row
                        Row(
                          children: [
                            _buildDataCard(
                                StringKeys.smartLoad, 
                                "18kWh",
                                AppColors.primary),
                            const SizedBox(width: 16),
                            _buildDataCard(
                                StringKeys.externalInv, 
                                "0kWh",
                                Colors.grey.shade600),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, String percentage) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          "$label $percentage",
          style: const TextStyle(
            color: Color(0xff4A4A68),
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildDataCard(String title, String value, Color valueColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.grey.shade200,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Color(0xff4A4A68),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                color: Colors.orange[300],
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}