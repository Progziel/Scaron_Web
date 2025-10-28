import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:gap/gap.dart';

class ActivityOverTimeChart extends StatelessWidget {
  ActivityOverTimeChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  StringKeys.activityOverTime,
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xff4A4A68),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                SizedBox(
                  height: 48,
                  child: EliosDropdown<String>(
                    width: 200,
                    items: [
                      StringKeys.yearlyText,
                      StringKeys.monthlyText,
                      StringKeys.weeklyText,
                    ],
                    onItemSelected: (item) {},
                    getLabel: (label) => label,
                  ),
                ),
                Gap(10),
              ],
            ),
            SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 1100,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 38,
                        getTitlesWidget: (value, _) {
                          const months = [
                            StringKeys.jaunaryText,
                            StringKeys.februaryText,
                            StringKeys.marchText,
                            StringKeys.aprilText,
                            StringKeys.mayText,
                            StringKeys.juneText,
                            StringKeys.julyText,
                            StringKeys.augText,
                            StringKeys.sepText,
                            StringKeys.octText,
                            StringKeys.novText,
                            StringKeys.decemberText
                          ];
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              months[value.toInt()],
                              style: TextStyle(
                                color: Colors.black.withOpacity(0.75),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        },
                        interval: 1,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 36,
                        getTitlesWidget: (value, _) {
                          if (value == 0 || value == 500 || value == 1000) {
                            return Text(
                              value.toInt().toString(),
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade400,
                                fontWeight: FontWeight.w500,
                              ),
                            );
                          }
                          return Container();
                        },
                        interval: 500,
                      ),
                    ),
                    topTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: Colors.grey[300],
                      strokeWidth: 1,
                    ),
                    horizontalInterval: 500,
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: List.generate(barData.length, (i) {
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: barData[i],
                          gradient: barGradient,
                          width: 24,
                          borderRadius: BorderRadius.circular(12),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: false,
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  final barGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      Color(0xFFFFC371), // Peach
      Color(0xFFFF5F6D), // Orange-pink
    ],
  );

  final List<double> barData = [
    250,
    800,
    500,
    1050,
    320,
    700,
    430,
    825,
    520,
    980,
    315,
    690
  ];
}
