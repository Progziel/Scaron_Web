import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class AccountOverviewSection extends StatelessWidget {
  const AccountOverviewSection({super.key, required this.active, required this.inactive});

  final int active;
  final int inactive;

  @override
  Widget build(BuildContext context) {
    final int activeUsers = active;
    final int inactiveUsers = inactive;
    final int totalUsers = activeUsers + inactiveUsers;

    return Card(
      color: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              StringKeys.accountOverview,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xff4A4A68),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _UserTypeRow(
                        color: const Color(0xFF4CD964), // Green
                        count: activeUsers,
                        label: StringKeys.activeUsers,
                      ),
                      const SizedBox(height: 24),
                      _UserTypeRow(
                        color: const Color(0xFFBDBDBD), // Gray
                        count: inactiveUsers,
                        label: StringKeys.inactiveUsers,
                        isActive: false,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                // Syncfusion Radial Gauge
                SizedBox(
                  width: 150, // Adjusted for gauge size
                  height: 150,
                  child: SfRadialGauge(
                    axes: <RadialAxis>[
                      RadialAxis(
                        minimum: 0,
                        maximum: (totalUsers == 0 ? 1 : totalUsers).toDouble(),
                        startAngle: 180,
                        endAngle: 0,
                        showLabels: false,
                        showTicks: false,
                        axisLineStyle: const AxisLineStyle(
                          thickness: 0.2,
                          color: Color(0xFFEEF1F8),
                        ),
                        pointers: <GaugePointer>[
                          RangePointer(
                            value: totalUsers.toDouble(),
                            width: 0.2,
                            color: const Color(0xFF4CD964),
                            enableAnimation: true,
                          ),
                        ],
                        ranges: <GaugeRange>[
                          GaugeRange(
                            startValue: 0,
                            endValue: activeUsers.toDouble(),
                            color: const Color(0xFF4CD964),
                          ),
                          GaugeRange(
                            startValue: activeUsers.toDouble(),
                            endValue: totalUsers.toDouble(),
                            color: const Color(0xFFBDBDBD),
                          ),
                        ],
                        annotations: <GaugeAnnotation>[
                          GaugeAnnotation(
                            widget: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '$totalUsers',
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF34305E),
                                  ),
                                ),
                                Text(
                                  StringKeys.users,
                                  style: const TextStyle(
                                    color: Color(0xFFBDBDBD),
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                            angle: 90,
                            positionFactor: 0.1,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }
}

class _UserTypeRow extends StatelessWidget {
  final Color color;
  final int count;
  final String label;
  final bool isActive;

  const _UserTypeRow({
    required this.color,
    required this.count,
    required this.label,
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: color,
              width: 3,
            ),
            color: color.withValues(alpha: 0.07),
          ),
          child: Center(
            child: Icon(
              Icons.show_chart_rounded,
              color: color,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$count',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
                fontSize: 16,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: isActive ? const Color(0xFF34305E) : Colors.grey,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ],
    );
  }
}