import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';
import '../../../../core/widgets/chart/chart_container.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../core/widgets/app_indicator.dart';
import '../../../../data/models/device_model/device_graph_model.dart';
import '../../../logic/device_detail/device_graph/device_graph_cubit.dart';
import '../../../logic/device_detail/device_graph/device_graph_state.dart';
import 'zoom_button.dart';

class DeviceGraphCard extends StatelessWidget {
  DeviceGraphCard({super.key});

  final GlobalKey<SfCartesianChartState> _chartKey = GlobalKey<SfCartesianChartState>();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceGraphCubit, DeviceGraphState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // TOP CONTROLS
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildTimeTabs(context, state),
                  const SizedBox(width: 16),
                  _buildDateSelector(context, state),
                ],
              ),
              const SizedBox(height: 24),
              
              // LEGENDS
              if (state.status == DeviceGraphStatus.loaded)
                _buildLegends(context, state),
              
              if (state.status == DeviceGraphStatus.loaded) const SizedBox(height: 32),

              // CHART
              if (state.status == DeviceGraphStatus.loaded)
                _buildChart(context, state)
              else if (state.status == DeviceGraphStatus.loading)
                const SizedBox(height: 350, child: Center(child: AppIndicator()))
              else
                const SizedBox(height: 350, child: SizedBox.shrink()),
            ],
          ),
        );
      },
    );
  }

  // --- TIME TABS ---
  Widget _buildTimeTabs(BuildContext context, DeviceGraphState state) {
    final periods = ['day', 'month', 'year'];
    final labels = ['Day', 'Month', 'Year'];
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE0E0E0)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(periods.length, (index) {
          final isSelected = state.selectedTimePeriod == periods[index];
          return GestureDetector(
            onTap: () {
              final now = DateTime.now();
              String dateStr = '';
              if (periods[index] == 'day') {
                dateStr = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
              } else if (periods[index] == 'month') {
                dateStr = "${now.year}-${now.month.toString().padLeft(2, '0')}";
              } else if (periods[index] == 'year') {
                dateStr = "${now.year}";
              }
              context.read<DeviceGraphCubit>().updateTimePeriod(periods[index], dateStr);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFAA61A) : Colors.transparent,
                border: Border(
                  right: index < periods.length - 1 
                      ? const BorderSide(color: Color(0xFFE0E0E0)) 
                      : BorderSide.none,
                ),
              ),
              child: Text(
                labels[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF666666),
                  fontSize: 14,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // --- DATE SELECTOR ---
  Widget _buildDateSelector(BuildContext context, DeviceGraphState state) {
    IconData icon = Icons.calendar_today_outlined;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: () => _shiftDate(context, state, -1),
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.chevron_left, color: Color(0xFF666666), size: 20),
          ),
        ),
        GestureDetector(
          onTap: () => _showDatePicker(context, state),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE0E0E0)),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.selectedDate.isEmpty ? '-' : state.selectedDate,
                  style: const TextStyle(color: Color(0xFF333333), fontSize: 14),
                ),
                const SizedBox(width: 8),
                Icon(icon, size: 16, color: const Color(0xFF999999)),
              ],
            ),
          ),
        ),
        InkWell(
          onTap: () => _shiftDate(context, state, 1),
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.chevron_right, color: Color(0xFF666666), size: 20),
          ),
        ),
      ],
    );
  }

  void _shiftDate(BuildContext context, DeviceGraphState state, int direction) {
     if (state.selectedDate.isEmpty) return;
     try {
       final period = state.selectedTimePeriod;
       DateTime current;
       if (period == 'day') {
           current = DateTime.parse(state.selectedDate);
           current = current.add(Duration(days: direction));
           final formatted = DateFormat('yyyy-MM-dd').format(current);
           context.read<DeviceGraphCubit>().updateTimePeriod(period, formatted);
       } else if (period == 'month') {
           current = DateTime.parse('${state.selectedDate}-01');
           current = DateTime(current.year, current.month + direction, 1);
           final formatted = DateFormat('yyyy-MM').format(current);
           context.read<DeviceGraphCubit>().updateTimePeriod(period, formatted);
       } else if (period == 'year') {
           int year = int.parse(state.selectedDate);
           year += direction;
           context.read<DeviceGraphCubit>().updateTimePeriod(period, '$year');
       }
     } catch (e) {
       AppLogger.error('Error shifting date: $e');
     }
  }

  Future<void> _showDatePicker(BuildContext context, DeviceGraphState state) async {
      if (state.selectedTimePeriod == 'year') return; 
      final DateTime initial = state.selectedDate.isNotEmpty && state.selectedDate.contains('-')
          ? DateTime.parse(state.selectedTimePeriod == 'month' ? '${state.selectedDate}-01' : state.selectedDate)
          : DateTime.now();

      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initial,
        firstDate: DateTime(2000),
        lastDate: DateTime(3000),
      );
      if (!context.mounted) return;
      if (picked != null) {
        String formatted = '';
        if (state.selectedTimePeriod == 'day') {
          formatted = DateFormat('yyyy-MM-dd').format(picked);
        } else if (state.selectedTimePeriod == 'month') {
          formatted = DateFormat('yyyy-MM').format(picked);
        } else {
          formatted = '${picked.year}';
        }
        context.read<DeviceGraphCubit>().updateTimePeriod(state.selectedTimePeriod, formatted);
      }
  }

  // --- LEGENDS ---
  Widget _buildLegends(BuildContext context, DeviceGraphState state) {
    List<Map<String, dynamic>> legends = [];
    final period = state.selectedTimePeriod;
    
    if (period == 'day') {
      legends = [
        {'label': 'Solar Power', 'key': 'Production', 'color': const Color(0xFFF44336), 'isLine': true},
        {'label': 'Grid', 'key': 'powerGrid', 'color': const Color(0xFF00BCD4), 'isLine': true},
        {'label': 'Load', 'key': 'Consumption', 'color': const Color(0xFF9C27B0), 'isLine': true},
        {'label': 'GEN', 'key': 'epsload', 'color': const Color(0xFFFF9800), 'isLine': true},
        {'label': 'Battery', 'key': 'powerBattery', 'color': const Color(0xFF2196F3), 'isLine': true},
        {'label': 'SOC', 'key': 'SOC', 'color': const Color(0xFF8BC34A), 'isLine': true},
      ];
    } else {
      legends = [
        {'label': 'Production', 'key': 'Production', 'color': const Color(0xFFF44336), 'isLine': false},
        {'label': 'Consumption', 'key': 'Consumption', 'color': const Color(0xFF5E35B1), 'isLine': false},
        {'label': 'To Grid', 'key': 'powerToGrid', 'color': const Color(0xFF00BFA5), 'isLine': false},
        {'label': 'From Grid', 'key': 'powerFromGrid', 'color': const Color(0xFF546E7A), 'isLine': false},
        {'label': 'GEN', 'key': 'epsload', 'color': const Color(0xFFFFB300), 'isLine': false},
      ];
    }

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16,
      runSpacing: 12,
      children: legends.map((leg) {
        final isVisible = state.visibleSeries.contains(leg['key']);
        return InkWell(
          onTap: () {
             context.read<DeviceGraphCubit>().toggleSeriesVisibility(leg['key']);
          },
          child: Opacity(
            opacity: isVisible ? 1.0 : 0.4,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leg['isLine']) ...[
                  Container(width: 12, height: 2, color: leg['color']),
                  Container(
                    width: 8, height: 8,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: leg['color']),
                  ),
                  Container(width: 12, height: 2, color: leg['color']),
                ] else ...[
                   Container(
                     width: 16, height: 8,
                     decoration: BoxDecoration(
                        gradient: LinearGradient(
                           colors: [
                             (leg['color'] as Color).withOpacity(0.5),
                             leg['color'],
                           ],
                           begin: Alignment.bottomCenter,
                           end: Alignment.topCenter,
                        ),
                        borderRadius: BorderRadius.circular(2)
                     ),
                   ),
                ],
                const SizedBox(width: 8),
                Text(
                  leg['label'],
                  style: const TextStyle(fontSize: 14, color: Color(0xFF333333), fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // --- CHART ---
  Widget _buildChart(BuildContext context, DeviceGraphState state) {
    final data = state.data ?? [];
    final period = state.selectedTimePeriod;
    final visibleSeries = state.visibleSeries;
    
    if (data.isEmpty) {
      return const SizedBox(
        height: 350,
        child: Center(child: Text('No Data Available')),
      );
    }
    
    final isDay = period == 'day';
    final List<CartesianSeries<DeviceGraphModel, String>> seriesList = [];
    
    if (isDay) {
       final lineDefinitions = [
        {'name': 'Solar Power', 'key': 'Production', 'color': const Color(0xFFF44336), 'yVal': (DeviceGraphModel d) => d.production?.toDouble() ?? 0.0},
        {'name': 'Grid', 'key': 'powerGrid', 'color': const Color(0xFF00BCD4), 'yVal': (DeviceGraphModel d) => d.powerGrid?.toDouble() ?? 0.0},
        {'name': 'Load', 'key': 'Consumption', 'color': const Color(0xFF9C27B0), 'yVal': (DeviceGraphModel d) => d.consumption?.toDouble() ?? 0.0},
        {'name': 'GEN', 'key': 'epsload', 'color': const Color(0xFFFF9800), 'yVal': (DeviceGraphModel d) => d.epsload?.toDouble() ?? 0.0},
        {'name': 'Battery', 'key': 'powerBattery', 'color': const Color(0xFF2196F3), 'yVal': (DeviceGraphModel d) => d.powerBattery?.toDouble() ?? 0.0},
       ];
       
       for (var ld in lineDefinitions) {
         if (visibleSeries.contains(ld['key'])) {
             seriesList.add(SplineSeries<DeviceGraphModel, String>(
               dataSource: data,
               xValueMapper: (d, _) => d.timeLabel,
               yValueMapper: (d, _) => (ld['yVal'] as double Function(DeviceGraphModel))(d),
               name: ld['name'] as String,
               color: ld['color'] as Color,
               width: 2,
               markerSettings: const MarkerSettings(isVisible: false),
             ));
         }
       }
       if (visibleSeries.contains('SOC')) {
           seriesList.add(SplineSeries<DeviceGraphModel, String>(
               dataSource: data,
               xValueMapper: (d, _) => d.timeLabel,
               yValueMapper: (d, _) => d.soc?.toDouble() ?? 0.0,
               name: 'SOC',
               color: const Color(0xFF8BC34A),
               width: 2,
               yAxisName: 'socAxis',
               markerSettings: const MarkerSettings(isVisible: false),
           ));
       }
    } else {
       final colDefinitions = [
        {'name': 'Production', 'key': 'Production', 'color': const Color(0xFFF44336), 'yVal': (DeviceGraphModel d) => d.production?.toDouble() ?? 0.0},
        {'name': 'Consumption', 'key': 'Consumption', 'color': const Color(0xFF5E35B1), 'yVal': (DeviceGraphModel d) => d.consumption?.toDouble() ?? 0.0},
        {'name': 'To Grid', 'key': 'powerToGrid', 'color': const Color(0xFF00BFA5), 'yVal': (DeviceGraphModel d) => d.powerToGrid?.toDouble() ?? 0.0},
        {'name': 'From Grid', 'key': 'powerFromGrid', 'color': const Color(0xFF546E7A), 'yVal': (DeviceGraphModel d) => d.powerFromGrid?.toDouble() ?? 0.0},
        {'name': 'GEN', 'key': 'epsload', 'color': const Color(0xFFFFB300), 'yVal': (DeviceGraphModel d) => d.epsload?.toDouble() ?? 0.0},
       ];
       for (var cd in colDefinitions) {
         if (visibleSeries.contains(cd['key'])) {
             seriesList.add(ColumnSeries<DeviceGraphModel, String>(
               dataSource: data,
               xValueMapper: (d, _) => d.timeLabel,
               yValueMapper: (d, _) => (cd['yVal'] as double Function(DeviceGraphModel))(d),
               name: cd['name'] as String,
               color: cd['color'] as Color,
               borderRadius: const BorderRadius.only(topLeft: Radius.circular(2), topRight: Radius.circular(2)),
               width: 0.2, 
               spacing: 0.1,
               gradient: LinearGradient(
                           colors: [
                             (cd['color'] as Color).withOpacity(0.1),
                             cd['color'] as Color,
                           ],
                           begin: Alignment.bottomCenter,
                           end: Alignment.topCenter,
                        ),
             ));
         }
       }
    }

    final zoomPanBehavior = ZoomPanBehavior(
      enablePinching: true,
      enablePanning: true,
      enableMouseWheelZooming: true,
      enableDoubleTapZooming: true,
      enableSelectionZooming: true,
      zoomMode: ZoomMode.x,
    );

    final locale = Localizations.localeOf(context);
    String Function(String) labelFormatter;
    if (period == 'day') {
      labelFormatter = (date) {
          try {
            final parsed = DateFormat('HH:mm', locale.toString()).parse(date);
            return DateFormat('HH:mm', locale.toString()).format(parsed);
          } catch (_) {
            return date;
          }
      };
    } else if (period == 'month') {
      labelFormatter = (date) {
          final dayNum = int.tryParse(date) ?? 0;
          if (dayNum > 0 && dayNum <= 31) {
            return '$dayNum';
          }
          return date;
      };
    } else {
      labelFormatter = (date) {
          final monthNum = int.tryParse(date) ?? 0;
          if (monthNum > 0 && monthNum <= 12) {
            return '$monthNum';
          }
          return date;
      };
    }

    return Column(
      children: [
        Row(
           mainAxisAlignment: MainAxisAlignment.end,
           children: [
               ZoomButton(icon: Icons.add, tooltip: "Zoom In", onTap: () => zoomPanBehavior.zoomIn()),
               const SizedBox(width: 8),
               ZoomButton(icon: Icons.remove, tooltip: "Zoom Out", onTap: () => zoomPanBehavior.zoomOut()),
               const SizedBox(width: 8),
               ZoomButton(icon: Icons.center_focus_strong_outlined, tooltip: "Reset Zoom", onTap: () => zoomPanBehavior.reset()),
           ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 350,
          child: ChartContainer(
            chartKey: _chartKey,
            onTrackballPositionChanging: (TrackballArgs args) {
                final info = args.chartPointInfo;
                if (info.seriesName != null && info.label != null) {
                    if (!info.label!.contains(' W') && !info.label!.contains(' %') && !info.label!.contains(' KWh')) {
                        if (isDay) {
                            if (info.seriesName!.contains('SOC')) {
                                info.label = '${info.label} %';
                            } else {
                                info.label = '${info.label} W';
                            }
                        } else {
                            info.label = '${info.label} KWh';
                        }
                    }
                }
            },
            primaryXAxis: CategoryAxis(
                axisLine: const AxisLine(color: Color(0xFFE0E0E0), width: 1),
                majorTickLines: const MajorTickLines(size: 0),
                majorGridLines: const MajorGridLines(width: 0),
                labelStyle: const TextStyle(color: Color(0xFF999999), fontSize: 10),
                labelPlacement: isDay ? LabelPlacement.onTicks : LabelPlacement.betweenTicks,
                axisLabelFormatter: (AxisLabelRenderDetails details) => ChartAxisLabel(
                    labelFormatter(details.text), details.textStyle
                ),
            ),
            primaryYAxis: NumericAxis(
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                majorGridLines: MajorGridLines(
                    width: 1, 
                    color: const Color(0xFFE0E0E0),
                    dashArray: const [5, 5],
                ),
                title: AxisTitle(
                    text: isDay ? 'Power(W)' : 'Energy(KWh)',
                    alignment: ChartAlignment.far,
                    textStyle: const TextStyle(color: Color(0xFF333333), fontSize: 13, fontWeight: FontWeight.bold),
                ),
                labelStyle: const TextStyle(color: Color(0xFF333333), fontSize: 12, fontWeight: FontWeight.w600),
                edgeLabelPlacement: EdgeLabelPlacement.shift,
            ),
            axes: isDay ? [
                NumericAxis(
                    name: 'socAxis',
                    opposedPosition: true,
                    minimum: 0,
                    maximum: 100,
                    axisLine: const AxisLine(width: 0),
                    majorTickLines: const MajorTickLines(size: 0),
                    majorGridLines: const MajorGridLines(width: 0),
                    title: AxisTitle(
                        text: 'SOC',
                        alignment: ChartAlignment.far,
                        textStyle: const TextStyle(color: Color(0xFF333333), fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                    labelStyle: const TextStyle(color: Color(0xFF333333), fontSize: 12, fontWeight: FontWeight.w600),
                    edgeLabelPlacement: EdgeLabelPlacement.shift,
                )
            ] : const <ChartAxis>[],
            series: seriesList,
            zoomPanBehavior: zoomPanBehavior,
            margin: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }
}
