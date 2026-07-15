import 'dart:math' as math;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../core/widgets/chart/chart_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../core/utils/spaces_util.dart';
import '../../../../core/widgets/app_indicator.dart';
import '../../../../core/widgets/no_data_widget.dart';
import '../../../../data/models/device_model/device_battery_graph_model.dart';
import '../../../logic/device_detail/device_graph/battery-graph_state.dart';
import '../../../logic/device_detail/device_graph/battery_graph_cubit.dart';
import 'zoom_button.dart';

class BatteryHistoricalGraphScreen extends StatelessWidget {
  const BatteryHistoricalGraphScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Historical Battery Curve',
          style: AppStyles.heading(fontSize: 18),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: BlocBuilder<DeviceBatteryGraphCubit, DeviceBatteryGraphState>(
        builder: (context, state) {
          if (state.status == DeviceBatteryGraphStatus.loading) {
            return const Center(child: AppIndicator());
          } else if (state.status == DeviceBatteryGraphStatus.error) {
            return NoDataWidget(
              onTap: () {
                context.read<DeviceBatteryGraphCubit>().init();
              },
            );
          }
          return _buildChart(context, state);
        },
      ),
    );
  }

  Widget _buildChart(BuildContext context, DeviceBatteryGraphState state) {
    final data = state.data;
    if (data.isEmpty) {
      return const Center(child: Text(StringKeys.noRecordAvailable));
    }

    final types = <Map<String, dynamic>>[
      {
        'name': 'SOC',
        'color': const Color(0xFF00E676),
        'yAxisName': 'yAxisLeft',
        'yMapper': (DeviceBatteryGraphModel d) => d.soc ?? 0.0
      },
      {
        'name': 'Current',
        'color': const Color(0xFFFFCA28),
        'yAxisName': 'yAxisLeft',
        'yMapper': (DeviceBatteryGraphModel d) => d.current ?? 0.0
      },
      {
        'name': 'Voltage',
        'color': const Color(0xFFB388FF),
        'yAxisName': 'yAxisRight',
        'yMapper': (DeviceBatteryGraphModel d) => d.voltage ?? 0.0
      },
      {
        'name': 'Power',
        'color': const Color(0xFF82B1FF),
        'yAxisName': 'yAxisRight',
        'yMapper': (DeviceBatteryGraphModel d) => d.power ?? 0.0
      },
    ];

    final series = types.map((typeInfo) {
      return LineSeries<DeviceBatteryGraphModel, String>(
        dataSource: data,
        xValueMapper: (d, _) => d.time ?? '',
        yValueMapper: (d, _) => (typeInfo['yMapper'] as double Function(
            DeviceBatteryGraphModel))(d),
        yAxisName: typeInfo['yAxisName'] as String?,
        name: typeInfo['name'] as String,
        color: typeInfo['color'] as Color,
        width: 1.5,
        markerSettings: const MarkerSettings(isVisible: false),
      );
    }).toList();

    String Function(String) labelFormatter = (String timeStr) {
      if (timeStr.isEmpty) return '';
      try {
        final parsed = DateTime.parse(timeStr);
        return DateFormat('HH:mm').format(parsed);
      } catch (e) {
        return timeStr;
      }
    };

    final zoomPanBehavior = ZoomPanBehavior(
      enablePinching: true,
      enablePanning: true,
      enableMouseWheelZooming: true,
      zoomMode: ZoomMode.x,
      enableDoubleTapZooming: true,
      enableSelectionZooming: true,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ZoomButton(
                icon: Icons.add,
                tooltip: "Zoom In",
                onTap: () {
                  zoomPanBehavior.zoomIn();
                },
              ),
              const SizedBox(width: 8),
              ZoomButton(
                icon: Icons.remove,
                tooltip: "Zoom Out",
                onTap: () {
                  zoomPanBehavior.zoomOut();
                },
              ),
              const SizedBox(width: 8),
              ZoomButton(
                icon: Icons.center_focus_strong_outlined,
                tooltip: "Reset Zoom",
                onTap: () {
                  zoomPanBehavior.reset();
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: SfCartesianChart(
              legend: const Legend(
                isVisible: true,
                position: LegendPosition.bottom,
                iconHeight: 12,
                iconWidth: 12,
              ),
              primaryXAxis: CategoryAxis(
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                labelStyle: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF666666),
                ),
                labelRotation: 45,
                labelIntersectAction: AxisLabelIntersectAction.rotate45,
                maximumLabels: 10,
                axisLabelFormatter: (details) => ChartAxisLabel(
                  labelFormatter(details.text),
                  details.textStyle,
                ),
              ),
              primaryYAxis: NumericAxis(
                name: 'yAxisLeft',
                title: AxisTitle(
                    text: '(A) (%)',
                    textStyle: const TextStyle(
                        fontSize: 12, color: Color(0xFF666666))),
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                majorGridLines: MajorGridLines(
                  width: 1,
                  color: Colors.grey.withOpacity(0.2),
                  dashArray: const [3, 3],
                ),
                labelStyle: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF666666),
                ),
              ),
              axes: <ChartAxis>[
                NumericAxis(
                  name: 'yAxisRight',
                  opposedPosition: true,
                  title: AxisTitle(
                      text: '(V) (W)',
                      textStyle: const TextStyle(
                          fontSize: 12, color: Color(0xFF666666))),
                  axisLine: const AxisLine(width: 0),
                  majorTickLines: const MajorTickLines(size: 0),
                  majorGridLines: const MajorGridLines(width: 0),
                  labelStyle: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF666666),
                  ),
                )
              ],
              series: series,
              zoomPanBehavior: zoomPanBehavior,
              plotAreaBorderWidth: 0,
              tooltipBehavior: TooltipBehavior(
                enable: true,
                color: Colors.white,
                borderWidth: 0,
                textStyle: const TextStyle(color: Colors.black),
              ),
              trackballBehavior: TrackballBehavior(
                enable: true,
                activationMode: ActivationMode.singleTap,
                tooltipDisplayMode: TrackballDisplayMode.groupAllPoints,
                tooltipSettings: const InteractiveTooltip(
                  enable: true,
                  borderWidth: 0,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
