import "package:flutter/material.dart";
import 'package:fl_chart/fl_chart.dart';

class AlertTimeGraph extends StatelessWidget {
  const  AlertTimeGraph({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 20,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: Colors.grey.withOpacity(0.1),
                strokeWidth: 0.5,
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final hours = [
                    '00:00', '01:00', '02:00', '03:00', '04:00', '05:00',
                    '06:00', '07:00', '08:00', '09:00', '10:00', '11:00'
                  ];
                  final index = value.toInt();
                  if (index >= 0 && index < hours.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        hours[index],
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 10,
                        ),
                      ),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 11,
          minY: 0,
          maxY: 100,
          lineBarsData: [
            LineChartBarData(
              spots: _getAlertTimeData(),
              isCurved: true,
              color: const Color(0xFFFF9500),
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  // Show red dot at alert time (around 7:00)
                  if (index == 17) {
                    return FlDotCirclePainter(
                      radius: 4,
                      color: Colors.red,
                      strokeWidth: 0,
                    );
                  }
                  return FlDotCirclePainter(
                    radius: 0,
                    color: Colors.transparent,
                  );
                },
              ),
              belowBarData: BarAreaData(show: false),
            ),
          ],
        ),
      ),
    );
  }

  List<FlSpot> _getAlertTimeData() {
    return [
      const FlSpot(0, 35),
      const FlSpot(0.5, 38),
      const FlSpot(1, 42),
      const FlSpot(1.5, 45),
      const FlSpot(2, 40),
      const FlSpot(2.5, 35),
      const FlSpot(3, 30),
      const FlSpot(3.5, 45),
      const FlSpot(4, 65),
      const FlSpot(4.5, 70),
      const FlSpot(5, 60),
      const FlSpot(5.5, 55),
      const FlSpot(6, 40),
      const FlSpot(6.2, 25),
      const FlSpot(6.4, 15),
      const FlSpot(6.6, 20),
      const FlSpot(6.8, 25),
      const FlSpot(7, 30), // Alert time with red dot
      const FlSpot(7.2, 35),
      const FlSpot(7.4, 45),
      const FlSpot(7.6, 55),
      const FlSpot(7.8, 65),
      const FlSpot(8, 60),
      const FlSpot(8.5, 55),
      const FlSpot(9, 50),
      const FlSpot(9.5, 45),
      const FlSpot(10, 40),
      const FlSpot(10.5, 35),
      const FlSpot(11, 30),
    ];
  }
}