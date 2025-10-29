import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/presentation/view/devicemanagement/device_management_screen.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_list_cubit.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_list_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

// Chart Section Widget
class DeviceChartCustom extends StatelessWidget {
  const DeviceChartCustom({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceListCubit, DeviceListState>(
      builder: (context, state) {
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
                    items: [StringKeys.monthlyText, StringKeys.yearlyText, StringKeys.dailyText],
                    onItemSelected: (item) {
                      // Handle period selection if needed
                    },
                    getLabel: (label) => label,
                  ),
                ],
              ),
              const Gap(20),
              if (state.isLoadingChart)
                const SizedBox(
                  height: 300,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (state.errorMessage != null)
                SizedBox(
                  height: 300,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Error: ${state.errorMessage}',
                          style: const TextStyle(color: Colors.red),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            context.read<DeviceListCubit>().refreshChart();
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              else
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
                        dataSource: _getChartData(state.deviceChart),
                        xValueMapper: (ChartData data, _) => data.month,
                        yValueMapper: (ChartData data, _) => data.inverters.toDouble(),
                        name: 'Inverters',
                        color: Colors.blue,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                      ),
                      ColumnSeries<ChartData, String>(
                        dataSource: _getChartData(state.deviceChart),
                        xValueMapper: (ChartData data, _) => data.month,
                        yValueMapper: (ChartData data, _) => data.batteries.toDouble(),
                        name: 'Batteries',
                        color: Colors.green,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                      ),
                      SplineSeries<ChartData, String>(
                        dataSource: _getChartData(state.deviceChart),
                        xValueMapper: (ChartData data, _) => data.month,
                        yValueMapper: (ChartData data, _) => data.total.toDouble(),
                        name: 'Total',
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
      },
    );
  }

  List<ChartData> _getChartData(deviceChart) {
    if (deviceChart?.chartData == null) {
      // Return empty data if no chart data available
      return List.generate(12, (index) {
        final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 
                       'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
        return ChartData(months[index], 0, 0, 0, 0);
      });
    }
    
    return deviceChart!.chartData.map<ChartData>((data) {
      return ChartData(
        data.month.toString(),
        data.inverters ?? 0,
        data.batteries ?? 0,
        0, // faults - not in API response
        data.total ?? 0,
      );
    }).toList();
  }
}
