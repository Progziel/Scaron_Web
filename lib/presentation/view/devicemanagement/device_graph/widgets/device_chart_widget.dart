import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';
import '../../../../../core/widgets/chart/chart_container.dart';
import '../../../../../core/translation/string_keys.dart';
import '../../../../../core/utils/app_logger_util.dart';
import '../../../../../data/models/device_model/device_graph_model.dart';
import '../../../../logic/device_detail/device_graph/device_graph_state.dart';
import '../zoom_button.dart';

/// Widget for displaying the device graph chart
class DeviceChartWidget extends StatelessWidget {
  final DeviceGraphState state;
  final GlobalKey<SfCartesianChartState> chartKey;

  const DeviceChartWidget({
    super.key,
    required this.state,
    required this.chartKey,
  });

  @override
  Widget build(BuildContext context) {
    final data = state.data ?? [];
    final timePeriod = state.selectedTimePeriod;
    final visibleSeries = state.visibleSeries;

    if (data.isEmpty) {
      return const SizedBox(
        height: 300,
        child: Center(child: Text(StringKeys.noChartsDataAvailable)),
      );
    }

    // ---------- Series definition ----------
    final types = <Map<String, dynamic>>[
      {
        'name': StringKeys.pvText,
        'key': 'Production',
        'color': const Color(0xFFFF9500),
        'yMapper': (DeviceGraphModel d) => d.production?.toDouble() ?? 0.0,
      },
      {
        'name': StringKeys.gridText,
        'key': 'powerGrid',
        'color': const Color(0xFF2196F3),
        'yMapper': (DeviceGraphModel d) {
          if (timePeriod == 'day') {
            return d.powerGrid?.toDouble() ?? 0.0;
          } else {
            return (d.powerToGrid?.toDouble() ?? 0.0) - (d.powerFromGrid?.toDouble() ?? 0.0);
          }
        },
      },
      {
        'name': StringKeys.load,
        'key': 'Consumption',
        'color': const Color(0xFFE53935),
        'yMapper': (DeviceGraphModel d) => d.consumption?.toDouble() ?? 0.0,
      },
      {
        'name': StringKeys.generation,
        'key': 'ConsumedDirectly',
        'color': const Color(0xFF4CAF50),
        'yMapper': (DeviceGraphModel d) => d.consumedDirectly?.toDouble() ?? 0.0,
      },
    ];

    final filteredTypes = types.where((type) => visibleSeries.contains(type['key'])).toList();

    final isBarChart = timePeriod.toLowerCase() == 'month' || timePeriod.toLowerCase() == 'year';

    final series = filteredTypes.map<CartesianSeries<DeviceGraphModel, String>>((typeInfo) {
      if (isBarChart) {
        return ColumnSeries<DeviceGraphModel, String>(
          dataSource: data,
          xValueMapper: (d, _) => d.timeLabel,
          yValueMapper: (d, _) => (typeInfo['yMapper'] as double Function(DeviceGraphModel))(d),
          name: typeInfo['name'] as String,
          color: typeInfo['color'] as Color,
          width: 0.6,
          spacing: 0.1,
        );
      } else {
        return LineSeries<DeviceGraphModel, String>(
          dataSource: data,
          xValueMapper: (d, _) => d.timeLabel,
          yValueMapper: (d, _) => (typeInfo['yMapper'] as double Function(DeviceGraphModel))(d),
          name: typeInfo['name'] as String,
          color: typeInfo['color'] as Color,
          width: 2,
          markerSettings: const MarkerSettings(isVisible: false),
        );
      }
    }).toList();

    // ---------- X-axis label formatter ----------
    final locale = Localizations.localeOf(context);
    String Function(String) labelFormatter;
    switch (timePeriod.toLowerCase()) {
      case 'day':
        labelFormatter = (date) {
          try {
            final parsed = DateFormat('HH:mm', locale.toString()).parse(date);
            return DateFormat('HH:mm', locale.toString()).format(parsed);
          } catch (_) {
            return date;
          }
        };
        break;
      case 'month':
        labelFormatter = (date) {
          final dayNum = int.tryParse(date) ?? 0;
          if (dayNum > 0 && dayNum <= 31) {
            final dateObj = DateTime(DateTime.now().year, DateTime.now().month, dayNum);
            return DateFormat('d', locale.toString()).format(dateObj);
          }
          return date;
        };
        break;
      case 'year':
        labelFormatter = (date) {
          final monthNum = int.tryParse(date) ?? 0;
          if (monthNum > 0 && monthNum <= 12) {
            final dateObj = DateTime(DateTime.now().year, monthNum);
            return DateFormat('MMM', locale.toString()).format(dateObj);
          }
          return date;
        };
        break;
      default:
        labelFormatter = (s) => s;
    }

    // ZoomPanBehavior with mouse wheel support
    final zoomPanBehavior = ZoomPanBehavior(
      enablePinching: true,
      enablePanning: true,
      enableMouseWheelZooming: true,
      enableDoubleTapZooming: true,
      enableSelectionZooming: true,
      zoomMode: ZoomMode.x,
    );

    return Column(
      children: [
        // Zoom buttons
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ZoomButton(
                icon: Icons.add,
                tooltip: "Zoom In",
                onTap: () {
                  AppLogger.info('Zoom In tapped');
                  zoomPanBehavior.zoomIn();
                },
              ),
              const SizedBox(width: 8),
              ZoomButton(
                icon: Icons.remove,
                tooltip: "Zoom Out",
                onTap: () {
                  AppLogger.info('Zoom Out tapped');
                  zoomPanBehavior.zoomOut();
                },
              ),
              const SizedBox(width: 8),
              ZoomButton(
                icon: Icons.center_focus_strong_outlined,
                tooltip: "Reset Zoom",
                onTap: () {
                  AppLogger.info('Reset Zoom tapped');
                  zoomPanBehavior.reset();
                },
              ),
            ],
          ),
        ),

        // Chart
        SizedBox(
          height: 300,
          child: ChartContainer(
            chartKey: chartKey,
            primaryXAxis: CategoryAxis(
              axisLine: const AxisLine(width: 0),
              majorTickLines: const MajorTickLines(size: 0),
              labelStyle: const TextStyle(fontSize: 12, color: Color(0xFF666666)),
              labelRotation: 45,
              labelIntersectAction: AxisLabelIntersectAction.rotate45,
              maximumLabels: 6,
              axisLabelFormatter: (details) => ChartAxisLabel(
                labelFormatter(details.text),
                details.textStyle,
              ),
            ),
            primaryYAxis: NumericAxis(
              axisLine: const AxisLine(width: 0),
              majorTickLines: const MajorTickLines(size: 0),
              majorGridLines: MajorGridLines(
                width: 1,
                color: Colors.grey.withOpacity(0.2),
                dashArray: const <double>[3, 3],
              ),
              labelStyle: const TextStyle(fontSize: 14, color: Color(0xFF666666)),
            ),
            series: series,
            zoomPanBehavior: zoomPanBehavior,
          ),
        ),
      ],
    );
  }
}
