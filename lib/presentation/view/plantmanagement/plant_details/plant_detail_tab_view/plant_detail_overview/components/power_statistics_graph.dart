import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class PowerStatisticsGraph extends StatelessWidget {
  const PowerStatisticsGraph({super.key});

  @override
  Widget build(BuildContext context) {
    return EliosContainerLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            StringKeys.plantStatistics,
            style: const TextStyle(
              color: Color(0xff4A4A68),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Divider(color: Colors.grey, thickness: 0.5),
          const SizedBox(height: 16),
          _buildLegend(),
          const SizedBox(height: 16),
          SizedBox(
            height: 280,
            child: _buildChart(),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Row(
      spacing: 70,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildLegendItem(StringKeys.pv, const Color(0xFFFF9500)),
        _buildLegendItem(StringKeys.battery, const Color(0xFF34C759)),
        _buildLegendItem(StringKeys.grid, const Color(0xFF007AFF)),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
              fontSize: 15, color: Colors.black54, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildChart() {
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 200,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: Colors.grey.withOpacity(0.2),
              strokeWidth: 0.5,
            );
          },
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              interval: 2,
              getTitlesWidget: (value, meta) {
                final hours = [
                  '00:00',
                  '01:00',
                  '02:00',
                  '03:00',
                  '04:00',
                  '05:00',
                  '06:00',
                  '07:00',
                  '08:00',
                  '09:00',
                  '10:00',
                  '11:00',
                  '12:00',
                  '13:00',
                  '14:00'
                ];
                final index = value.toInt();
                if (index >= 0 && index < hours.length && index % 2 == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      hours[index],
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: 200,
              getTitlesWidget: (value, meta) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Text(
                    value.toInt().toString(),
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(
          show: false,
        ),
        minX: 0,
        maxX: 14,
        minY: 0,
        maxY: 800,
        lineBarsData: [
          // PV Line (Orange)
          LineChartBarData(
            spots: _getPVData(),
            isCurved: true,
            color: const Color(0xFFFF9500),
            barWidth: 2,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: const Color(0xFFFF9500).withOpacity(0.1),
            ),
          ),
          // Battery Line (Green)
          LineChartBarData(
            spots: _getBatteryData(),
            isCurved: true,
            color: const Color(0xFF34C759),
            barWidth: 2,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: const Color(0xFF34C759).withOpacity(0.1),
            ),
          ),
          // Grid Line (Blue)
          LineChartBarData(
            spots: _getGridData(),
            isCurved: true,
            color: const Color(0xFF007AFF),
            barWidth: 2,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: const Color(0xFF007AFF).withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }

  List<FlSpot> _getPVData() {
    // Sample PV data that follows the pattern in the image
    return [
      const FlSpot(0, 420),
      const FlSpot(0.5, 400),
      const FlSpot(1, 380),
      const FlSpot(1.5, 400),
      const FlSpot(2, 450),
      const FlSpot(2.5, 480),
      const FlSpot(3, 520),
      const FlSpot(3.5, 580),
      const FlSpot(4, 600),
      const FlSpot(4.5, 580),
      const FlSpot(5, 520),
      const FlSpot(5.5, 480),
      const FlSpot(6, 460),
      const FlSpot(6.5, 480),
      const FlSpot(7, 500),
      const FlSpot(7.5, 520),
      const FlSpot(8, 500),
      const FlSpot(8.5, 480),
      const FlSpot(9, 460),
      const FlSpot(9.5, 480),
      const FlSpot(10, 520),
      const FlSpot(10.5, 580),
      const FlSpot(11, 650),
      const FlSpot(11.5, 680),
      const FlSpot(12, 620),
      const FlSpot(12.5, 580),
      const FlSpot(13, 520),
      const FlSpot(13.5, 480),
      const FlSpot(14, 450),
    ];
  }

  List<FlSpot> _getBatteryData() {
    // Sample Battery data
    return [
      const FlSpot(0, 480),
      const FlSpot(0.5, 460),
      const FlSpot(1, 450),
      const FlSpot(1.5, 470),
      const FlSpot(2, 500),
      const FlSpot(2.5, 520),
      const FlSpot(3, 480),
      const FlSpot(3.5, 460),
      const FlSpot(4, 450),
      const FlSpot(4.5, 470),
      const FlSpot(5, 500),
      const FlSpot(5.5, 520),
      const FlSpot(6, 540),
      const FlSpot(6.5, 520),
      const FlSpot(7, 500),
      const FlSpot(7.5, 480),
      const FlSpot(8, 460),
      const FlSpot(8.5, 480),
      const FlSpot(9, 520),
      const FlSpot(9.5, 580),
      const FlSpot(10, 620),
      const FlSpot(10.5, 640),
      const FlSpot(11, 600),
      const FlSpot(11.5, 550),
      const FlSpot(12, 500),
      const FlSpot(12.5, 450),
      const FlSpot(13, 420),
      const FlSpot(13.5, 450),
      const FlSpot(14, 480),
    ];
  }

  List<FlSpot> _getGridData() {
    // Sample Grid data (more stable/flat line)
    return [
      const FlSpot(0, 200),
      const FlSpot(0.5, 205),
      const FlSpot(1, 200),
      const FlSpot(1.5, 195),
      const FlSpot(2, 200),
      const FlSpot(2.5, 205),
      const FlSpot(3, 200),
      const FlSpot(3.5, 195),
      const FlSpot(4, 200),
      const FlSpot(4.5, 205),
      const FlSpot(5, 210),
      const FlSpot(5.5, 215),
      const FlSpot(6, 220),
      const FlSpot(6.5, 215),
      const FlSpot(7, 210),
      const FlSpot(7.5, 205),
      const FlSpot(8, 200),
      const FlSpot(8.5, 195),
      const FlSpot(9, 200),
      const FlSpot(9.5, 205),
      const FlSpot(10, 210),
      const FlSpot(10.5, 205),
      const FlSpot(11, 200),
      const FlSpot(11.5, 195),
      const FlSpot(12, 180),
      const FlSpot(12.5, 190),
      const FlSpot(13, 200),
      const FlSpot(13.5, 205),
      const FlSpot(14, 210),
    ];
  }
}
