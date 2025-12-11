import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../core/utils/spaces_util.dart';
import '../../../../core/widgets/app_indicator.dart';
import '../../../../core/widgets/no_data_widget.dart';
import '../../../../core/widgets/text_field_widget.dart';
import '../../../../data/models/device_model/device_battery_graph_model.dart';
import '../../../logic/device_detail/device_graph/battery-graph_state.dart';
import '../../../logic/device_detail/device_graph/battery_graph_cubit.dart';
import 'zoom_button.dart';

class DeviceBatteryGraphCard extends StatelessWidget {
  final String sn;

  const DeviceBatteryGraphCard({
    super.key,
    required this.sn,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceBatteryGraphCubit, DeviceBatteryGraphState>(
      builder: (context, state) {
        AppLogger.info('DeviceBatteryGraphCard state: $state');
        return Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    StringKeys.operatingData,
                    style: AppStyles.heading(fontSize: 18),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      Icons.refresh,
                      size: 20,
                      color: Color(0xFF666666),
                    ),
                    onPressed: () {
                      context.read<DeviceBatteryGraphCubit>().init();
                    },
                  ),
                ],
              ),
              Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: _buildDatePicker(context, state)),
              const SpaceH20(),
              if (state.status == DeviceBatteryGraphStatus.loading)
                const Center(child: AppIndicator())
              else if (state.status == DeviceBatteryGraphStatus.error)
                NoDataWidget(
                  onTap: () {
                    context.read<DeviceBatteryGraphCubit>().updateDate(
                        "${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}");
                  },
                )
              else if (state.status == DeviceBatteryGraphStatus.loaded &&
                  state.data.isNotEmpty)
                _buildDataIndicators(state.data)
              else
                const SizedBox.shrink(),
              const SpaceH20(),
              _buildChart(state),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDatePicker(BuildContext context, DeviceBatteryGraphState state) {
    return SizedBox(
      width: 160,
      child: GestureDetector(
        onTap: () async {
          final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: DateTime.parse(state.selectedDate),
            firstDate: DateTime(2000),
            lastDate: DateTime(3000),
          );
          if (picked != null) {
            final formattedDate = DateFormat('yyyy-MM-dd').format(picked);
            context.read<DeviceBatteryGraphCubit>().updateDate(formattedDate);
          }
        },
        child: AbsorbPointer(
            child: TextFieldWidget(
          labelText: StringKeys.selectDate,
          controller: TextEditingController(
            text: DateFormat('yyyy-MM-dd')
                .format(DateTime.parse(state.selectedDate)),
          ),
        )),
      ),
    );
  }

  Widget _buildDataIndicators(List<DeviceBatteryGraphModel> data) {
    if (data.isEmpty) return const SizedBox.shrink();

    final totalPower =
        data.fold<double>(0.0, (sum, item) => sum + (item.power ?? 0.0));
    final totalChg =
        data.fold<double>(0.0, (sum, item) => sum + (item.batteryChg ?? 0.0));
    final totalDischg = data.fold<double>(
        0.0, (sum, item) => sum + (item.batteryDischg ?? 0.0));
    final avgSoc =
        data.fold<double>(0.0, (sum, item) => sum + (item.soc ?? 0.0)) /
            data.length;
    final avgVoltage =
        data.fold<double>(0.0, (sum, item) => sum + (item.voltage ?? 0.0)) /
            data.length;
    final avgTemp =
        data.fold<double>(0.0, (sum, item) => sum + (item.avgTemp ?? 0.0)) /
            data.length;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildDataIndicator(
                'Power',
                '${totalPower.toStringAsFixed(2)}kW',
                const Color(0xFFFF9500),
              ),
            ),
            Expanded(
              child: _buildDataIndicator(
                'Charge',
                '${totalChg.toStringAsFixed(2)}kW',
                const Color(0xFF2196F3),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildDataIndicator(
                'Discharge',
                '${totalDischg.toStringAsFixed(2)}kW',
                const Color(0xFFE53935),
              ),
            ),
            Expanded(
              child: _buildDataIndicator(
                'Avg SOC',
                '${avgSoc.toStringAsFixed(2)}%',
                const Color(0xFF4CAF50),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildDataIndicator(
                'Avg Voltage',
                '${avgVoltage.toStringAsFixed(2)}V',
                const Color(0xFF9C27B0),
              ),
            ),
            Expanded(
              child: _buildDataIndicator(
                'Avg Temp',
                '${avgTemp.toStringAsFixed(2)}°C',
                const Color(0xFF607D8B),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDataIndicator(
    String label,
    String value,
    Color color, {
    bool isFullWidth = false,
  }) {
    return Row(
      children: [
        Container(
          width: 15,
          height: 15,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: AppStyles.body(),
        ),
        Text(
          value,
          style: AppStyles.body(color: AppColors.textBlack),
        ),
      ],
    );
  }

  Widget _buildChart(DeviceBatteryGraphState state) {
    final data = state.data;
    if (data.isEmpty) {
      return const SizedBox(
        height: 300,
        child: Center(child: Text(StringKeys.noChartsDataAvailable)),
      );
    }

    // Series definition
    final types = <Map<String, dynamic>>[
      {
        'name': 'SOC',
        'color': const Color(0xFF4CAF50),
        'yMapper': (DeviceBatteryGraphModel d) => d.soc ?? 0.0
      },
      {
        'name': 'Voltage',
        'color': const Color(0xFF2196F3),
        'yMapper': (DeviceBatteryGraphModel d) => d.voltage ?? 0.0
      },
      {
        'name': 'Power',
        'color': const Color(0xFFFF9500),
        'yMapper': (DeviceBatteryGraphModel d) => d.power ?? 0.0
      },
      {
        'name': 'Charge',
        'color': const Color(0xFF4CAF50),
        'yMapper': (DeviceBatteryGraphModel d) => d.batteryChg ?? 0.0
      },
      {
        'name': 'Discharge',
        'color': const Color(0xFFE53935),
        'yMapper': (DeviceBatteryGraphModel d) => d.batteryDischg ?? 0.0
      },
      {
        'name': 'Avg Temp',
        'color': const Color(0xFF607D8B),
        'yMapper': (DeviceBatteryGraphModel d) => d.avgTemp ?? 0.0
      },
    ];

    final series = types.map((typeInfo) {
      return LineSeries<DeviceBatteryGraphModel, String>(
        dataSource: data,
        xValueMapper: (d, _) => d.time ?? '',
        yValueMapper: (d, _) => (typeInfo['yMapper'] as double Function(
            DeviceBatteryGraphModel))(d),
        name: typeInfo['name'] as String,
        color: typeInfo['color'] as Color,
        width: 2,
        markerSettings: MarkerSettings(
          isVisible: true,
          height: 4,
          width: 4,
          color: typeInfo['color'] as Color,
        ),
      );
    }).toList();

    // X-axis time formatter (HH:mm)
    String Function(String) labelFormatter = (String timeStr) {
      try {
        final parsed = DateFormat('HH:mm').parse(timeStr);
        return DateFormat('HH:mm').format(parsed);
      } catch (e) {
        return timeStr;
      }
    };

    // ✅ FIX: Initialize ZoomPanBehavior BEFORE using it
    final zoomPanBehavior = ZoomPanBehavior(
      enablePinching: true,
      enablePanning: true,
      enableMouseWheelZooming: true,
      zoomMode: ZoomMode.x,
      enableDoubleTapZooming: true,
      enableSelectionZooming: true,
    );

    return Column(
      children: [
        // ZOOM BUTTONS
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ZoomButton(
                icon: Icons.add,
                tooltip: "Zoom In",
                onTap: () {
                  AppLogger.info('Battery Graph: Zoom In tapped');
                  zoomPanBehavior.zoomIn();
                },
              ),
              const SizedBox(width: 8),
              ZoomButton(
                icon: Icons.remove,
                tooltip: "Zoom Out",
                onTap: () {
                  AppLogger.info('Battery Graph: Zoom Out tapped');
                  zoomPanBehavior.zoomOut();
                },
              ),
              const SizedBox(width: 8),
              ZoomButton(
                icon: Icons.center_focus_strong_outlined,
                tooltip: "Reset Zoom",
                onTap: () {
                  AppLogger.info('Battery Graph: Reset Zoom tapped');
                  zoomPanBehavior.reset();
                },
              ),
            ],
          ),
        ),

        // CHART WITH MOUSE WHEEL ZOOM (NO PAGE SCROLL)
        SizedBox(
          height: 300,
          child: _ChartZoomWrapper(
            zoomPanBehavior: zoomPanBehavior,
            child: SfCartesianChart(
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
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                majorGridLines: MajorGridLines(
                  width: 1,
                  color: Colors.grey.withOpacity(0.2),
                  dashArray: const [3, 3],
                ),
                labelStyle: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF666666),
                ),
              ),
              plotAreaBorderWidth: 0,
              series: series,
              zoomPanBehavior: zoomPanBehavior, // ✅ Now properly initialized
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
        ),
      ],
    );
  }
// Widget _buildChart(DeviceBatteryGraphState state) {
//     final data = state.data;
//     if (data.isEmpty) {
//       return const SizedBox(height: 300, child: Center(child: Text(StringKeys.noChartsDataAvailable)));
//     }

//     // Series definition
//     final types = <Map<String, dynamic>>[
//       {'name': 'SOC', 'color': const Color(0xFF4CAF50), 'yMapper': (DeviceBatteryGraphModel d) => d.soc ?? 0.0},
//       {'name': 'Voltage', 'color': const Color(0xFF2196F3), 'yMapper': (DeviceBatteryGraphModel d) => d.voltage ?? 0.0},
//       {'name': 'Power', 'color': const Color(0xFFFF9500), 'yMapper': (DeviceBatteryGraphModel d) => d.power ?? 0.0},
//       {'name': 'Charge', 'color': const Color(0xFF4CAF50), 'yMapper': (DeviceBatteryGraphModel d) => d.batteryChg ?? 0.0},
//       {'name': 'Discharge', 'color': const Color(0xFFE53935), 'yMapper': (DeviceBatteryGraphModel d) => d.batteryDischg ?? 0.0},
//       {'name': 'Avg Temp', 'color': const Color(0xFF607D8B), 'yMapper': (DeviceBatteryGraphModel d) => d.avgTemp ?? 0.0},
//     ];

//     final series = types.map((typeInfo) {
//       return LineSeries<DeviceBatteryGraphModel, String>(
//         dataSource: data,
//         xValueMapper: (d, _) => d.time ?? '',
//         yValueMapper: (d, _) => (typeInfo['yMapper'] as double Function(DeviceBatteryGraphModel))(d),
//         name: typeInfo['name'] as String,
//         color: typeInfo['color'] as Color,
//         width: 2,
//         markerSettings: const MarkerSettings(isVisible: true, height: 4, width: 4),
//       );
//     }).toList();

//     // X-axis time formatter (HH:mm)
//     String Function(String) labelFormatter = (String timeStr) {
//       try {
//         final parsed = DateFormat('HH:mm').parse(timeStr);
//         return DateFormat('HH:mm').format(parsed);
//       } catch (e) {
//         return timeStr;
//       }
//     };

//     // Zoom behavior reference
//     late ZoomPanBehavior zoomPanBehavior;

//     return Column(
//       children: [
//         // ZOOM BUTTONS
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children: [
//               ZoomButton(icon: Icons.add, tooltip: "Zoom In", onTap: () => zoomPanBehavior.zoomIn()),
//               const SizedBox(width: 8),
//               ZoomButton(icon: Icons.remove, tooltip: "Zoom Out", onTap: () => zoomPanBehavior.zoomOut()),
//               const SizedBox(width: 8),
//               ZoomButton(icon: Icons.center_focus_strong_outlined, tooltip: "Reset Zoom", onTap: () => zoomPanBehavior.reset()),
//             ],
//           ),
//         ),

//         // CHART WITH MOUSE WHEEL ZOOM (NO PAGE SCROLL)
//         SizedBox(
//           height: 300,
//           child: Listener(
//             onPointerSignal: (event) {
//               if (event is PointerScrollEvent) {
//                 final delta = event.scrollDelta.dy;
//                 if (delta > 0) zoomPanBehavior.zoomOut();
//                 if (delta < 0) zoomPanBehavior.zoomIn();
//               }
//             },
//             child: SfCartesianChart(
//               primaryXAxis: CategoryAxis(
//                 axisLine: const AxisLine(width: 0),
//                 majorTickLines: const MajorTickLines(size: 0),
//                 labelStyle: const TextStyle(fontSize: 12, color: Color(0xFF666666)),
//                 labelRotation: 45,
//                 labelIntersectAction: AxisLabelIntersectAction.rotate45,
//                 maximumLabels: 10,
//                 axisLabelFormatter: (details) => ChartAxisLabel(labelFormatter(details.text), details.textStyle),
//               ),
//               primaryYAxis: NumericAxis(
//                 axisLine: const AxisLine(width: 0),
//                 majorTickLines: const MajorTickLines(size: 0),
//                 majorGridLines: MajorGridLines(width: 1, color: Colors.grey.withOpacity(0.2), dashArray: const [3, 3]),
//                 labelStyle: const TextStyle(fontSize: 14, color: Color(0xFF666666)),
//               ),
//               plotAreaBorderWidth: 0,
//               series: series,
//               zoomPanBehavior: zoomPanBehavior = ZoomPanBehavior(
//                 enablePinching: true,
//                 enablePanning: true,
//                 enableMouseWheelZooming: true,
//                 zoomMode: ZoomMode.x,
//                 enableDoubleTapZooming: true,
//                 enableSelectionZooming: true,
//               ),
//               trackballBehavior: TrackballBehavior(
//                 enable: true,
//                 activationMode: ActivationMode.singleTap,
//                 tooltipDisplayMode: TrackballDisplayMode.groupAllPoints,
//                 tooltipSettings: const InteractiveTooltip(enable: true, borderWidth: 0, color: Colors.white),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
}

// Wrapper widget to prevent page zoom when zooming chart
class _ChartZoomWrapper extends StatefulWidget {
  final Widget child;
  final ZoomPanBehavior zoomPanBehavior;

  const _ChartZoomWrapper({
    required this.child,
    required this.zoomPanBehavior,
  });

  @override
  State<_ChartZoomWrapper> createState() => _ChartZoomWrapperState();
}

class _ChartZoomWrapperState extends State<_ChartZoomWrapper> {
  bool _isHovering = false;
  bool _isInteracting = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          _isHovering = true;
        });
      },
      onExit: (_) {
        setState(() {
          _isHovering = false;
          _isInteracting = false;
        });
      },
      child: GestureDetector(
        onScaleStart: (_) {
          setState(() {
            _isInteracting = true;
          });
        },
        onScaleUpdate: (_) {
          setState(() {
            _isInteracting = true;
          });
        },
        onScaleEnd: (_) {
          Future.delayed(const Duration(milliseconds: 200), () {
            if (mounted && !_isHovering) {
              setState(() {
                _isInteracting = false;
              });
            }
          });
        },
        behavior: HitTestBehavior.opaque,
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            // Block page scroll/zoom when hovering or interacting with chart
            if (_isInteracting || _isHovering) {
              return true;
            }
            return false;
          },
          child: Listener(
            onPointerSignal: (event) {
              if (_isHovering) {
                final scrollEvent = event;
                if (scrollEvent is PointerScrollEvent) {
                  final delta = scrollEvent.scrollDelta.dy;
                  if (delta > 0) {
                    widget.zoomPanBehavior.zoomOut();
                  } else if (delta < 0) {
                    widget.zoomPanBehavior.zoomIn();
                  }
                  setState(() {
                    _isInteracting = true;
                  });
                  Future.delayed(const Duration(milliseconds: 300), () {
                    if (mounted && !_isHovering) {
                      setState(() {
                        _isInteracting = false;
                      });
                    }
                  });
                }
              }
            },
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
