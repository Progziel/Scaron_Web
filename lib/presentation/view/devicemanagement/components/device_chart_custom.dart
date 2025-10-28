
// Device Card Widget
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/presentation/view/devicemanagement/device_management_screen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

// Chart Section Widget
class DeviceChartCustom extends StatelessWidget {
  const DeviceChartCustom({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                StringKeys.deviceperformanceText,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              EliosDropdown<String>(
                width: 200,
                items: [  StringKeys.monthlyText,   StringKeys.yearlyText,   StringKeys.dailyText,],
                onItemSelected: (item) {},
                getLabel: (label) => label,
              ),
            ],
          ),
          const Gap(20),
          SizedBox(
            height: 300,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(
                majorGridLines: const MajorGridLines(width: 0),
              ),
              primaryYAxis: NumericAxis(
                majorGridLines: MajorGridLines(
                  width: 0.5,
                  color: Colors.grey[300],
                ),
                axisLine: const AxisLine(width: 0),
              ),
              tooltipBehavior: TooltipBehavior(enable: true),
              legend: Legend(
                isVisible: true,
                position: LegendPosition.bottom,
              ),
              series: <CartesianSeries<ChartData, String>>[
                ColumnSeries<ChartData, String>(
                  dataSource: _getChartData(context),
                  xValueMapper: (ChartData data, _) => data.month,
                  yValueMapper: (ChartData data, _) => data.online,
                  name: StringKeys.onlinText,
                  color: Colors.green,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
                ColumnSeries<ChartData, String>(
                  dataSource: _getChartData(context),
                  xValueMapper: (ChartData data, _) => data.month,
                  yValueMapper: (ChartData data, _) => data.offline,
                  name: StringKeys.offlineText,
                  color: Colors.grey,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
                ColumnSeries<ChartData, String>(
                  dataSource: _getChartData(context),
                  xValueMapper: (ChartData data, _) => data.month,
                  yValueMapper: (ChartData data, _) => data.faults,
                  name: StringKeys.faultsText,
                  color: Colors.red,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
                SplineSeries<ChartData, String>(
                  dataSource: _getChartData(context),
                  xValueMapper: (ChartData data, _) => data.month,
                  yValueMapper: (ChartData data, _) => data.total,
                  name: StringKeys.totalText,
                  color: Colors.orange,
                  width: 2,
                  markerSettings: const MarkerSettings(
                    isVisible: true,
                    width: 8,
                    height: 8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<ChartData> _getChartData(BuildContext context) {
    return [
      ChartData('Jan', 68, 42, 33, 143),
      ChartData('Feb', 50, 21, 37, 108),
      ChartData('Mar', 82, 34, 20, 136),
      ChartData('Apr', 47, 41, 15, 103),
      ChartData('May', 70, 11, 15, 96),
      ChartData('Jun', 99, 52, 53, 204),
      ChartData('Jul', 93, 18, 36, 147),
      ChartData('Aug', 94, 82, 40, 216),
      ChartData('Sep', 84, 54, 29, 167),
      ChartData('Oct', 92, 52, 63, 207),
      ChartData('Nov', 57, 29, 69, 155),
      ChartData('Dec', 87, 43, 18, 148),
    ];
  }
}
