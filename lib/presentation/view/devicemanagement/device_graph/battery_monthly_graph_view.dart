import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../core/widgets/chart/chart_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/utils/spaces_util.dart';
import '../../../../core/widgets/app_indicator.dart';
import '../../../../core/widgets/no_data_widget.dart';
import '../../../../data/models/device_model/device_battery_graph_model.dart';
import '../../../logic/device_detail/device_graph/battery_monthly_graph_state.dart';
import '../../../logic/device_detail/device_graph/battery_monthly_graph_cubit.dart';

class DeviceBatteryMonthlyGraphCard extends StatelessWidget {
  final String sn;

  const DeviceBatteryMonthlyGraphCard({
    super.key,
    required this.sn,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceBatteryMonthlyGraphCubit,
        DeviceBatteryMonthlyGraphState>(
      builder: (context, state) {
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Battery Energy Chart',
                    style: AppStyles.heading(fontSize: 18),
                  ),
                  const Spacer(),
                  _buildPeriodSwitches(context, state),
                  const SizedBox(width: 10),
                  _buildDatePicker(context, state),
                ],
              ),
              const SpaceH20(),
              if (state.status == DeviceBatteryMonthlyGraphStatus.loading)
                const Center(child: AppIndicator())
              else if (state.status == DeviceBatteryMonthlyGraphStatus.error)
                NoDataWidget(
                  onTap: () {
                    context.read<DeviceBatteryMonthlyGraphCubit>().init();
                  },
                )
              else
                _buildChart(state),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPeriodSwitches(
      BuildContext context, DeviceBatteryMonthlyGraphState state) {
    Widget buildButton(String label, String value) {
      final isSelected = state.period == value;
      return GestureDetector(
        onTap: () {
          if (!isSelected) {
            String newDate = state.selectedDate;
            final now = DateTime.now();
            if (value == 'daily') {
              newDate = DateFormat('yyyy-MM-dd').format(now);
            } else if (value == 'monthly') {
              newDate = DateFormat('yyyy-MM').format(now);
            } else if (value == 'yearly') {
              newDate = DateFormat('yyyy').format(now);
            }
            context
                .read<DeviceBatteryMonthlyGraphCubit>()
                .updateDateAndPeriod(newDate, value);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFFCA28) : Colors.transparent,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            label,
            style: AppStyles.body1(
              color:
                  isSelected ? Colors.white : (Colors.grey[600] ?? Colors.grey),
            ).copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.05),
        borderRadius: BorderRadius.circular(6),
      ),
      padding: const EdgeInsets.all(2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          buildButton('Day', 'daily'),
          buildButton('Month', 'monthly'),
          buildButton('Year', 'yearly'),
        ],
      ),
    );
  }

  Widget _buildDatePicker(
      BuildContext context, DeviceBatteryMonthlyGraphState state) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left, color: Colors.grey),
            onPressed: () {
              _shiftDate(context, state, -1);
            },
          ),
          GestureDetector(
            onTap: () async {
              DateTime initialDate = DateTime.now();
              int year = DateTime.now().year;
              int month = DateTime.now().month;
              int day = DateTime.now().day;

              if (state.selectedDate.length >= 4) {
                year = int.parse(state.selectedDate.substring(0, 4));
              }
              if (state.selectedDate.length >= 7) {
                month = int.parse(state.selectedDate.substring(5, 7));
              }
              if (state.selectedDate.length >= 10) {
                day = int.parse(state.selectedDate.substring(8, 10));
              }
              initialDate = DateTime(year, month, day);

              final DateTime? picked = await showDatePicker(
                context: context,
                initialDate: initialDate,
                firstDate: DateTime(2000),
                lastDate: DateTime(3000),
                initialDatePickerMode: state.period == 'yearly'
                    ? DatePickerMode.year
                    : DatePickerMode.day,
              );

              if (picked != null) {
                String formatStr = 'yyyy-MM-dd';
                if (state.period == 'yearly') formatStr = 'yyyy';
                if (state.period == 'monthly') formatStr = 'yyyy-MM';
                final formattedDate = DateFormat(formatStr).format(picked);
                context
                    .read<DeviceBatteryMonthlyGraphCubit>()
                    .updateDateAndPeriod(formattedDate, state.period);
              }
            },
            child: Text(
              state.selectedDate,
              style: AppStyles.body1(color: AppColors.textBlack),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right, color: Colors.grey),
            onPressed: () {
              _shiftDate(context, state, 1);
            },
          ),
        ],
      ),
    );
  }

  void _shiftDate(BuildContext context, DeviceBatteryMonthlyGraphState state,
      int direction) {
    if (state.selectedDate.isEmpty) return;
    try {
      if (state.period == 'yearly') {
        int year = int.parse(state.selectedDate);
        year += direction;
        context
            .read<DeviceBatteryMonthlyGraphCubit>()
            .updateDateAndPeriod(year.toString(), state.period);
      } else if (state.period == 'monthly') {
        int year = int.parse(state.selectedDate.substring(0, 4));
        int month = int.parse(state.selectedDate.substring(5, 7));
        DateTime date = DateTime(year, month);
        DateTime newDate = DateTime(date.year, date.month + direction);
        context.read<DeviceBatteryMonthlyGraphCubit>().updateDateAndPeriod(
            DateFormat('yyyy-MM').format(newDate), state.period);
      } else {
        DateTime date = DateFormat('yyyy-MM-dd').parse(state.selectedDate);
        DateTime newDate = date.add(Duration(days: direction));
        context.read<DeviceBatteryMonthlyGraphCubit>().updateDateAndPeriod(
            DateFormat('yyyy-MM-dd').format(newDate), state.period);
      }
    } catch (_) {}
  }

  Widget _buildChart(DeviceBatteryMonthlyGraphState state) {
    final data = state.data;
    if (data.isEmpty) {
      return const SizedBox(
        height: 300,
        child: Center(child: Text(StringKeys.noChartsDataAvailable)),
      );
    }

    final zoomPanBehavior = ZoomPanBehavior(
      enablePinching: true,
      enablePanning: true,
      enableMouseWheelZooming: true,
      zoomMode: ZoomMode.x,
      enableDoubleTapZooming: true,
      enableSelectionZooming: true,
    );

    final double initialFactor =
        data.isNotEmpty ? (10 / data.length).clamp(0.01, 1.0) : 1.0;

    String Function(String) labelFormatter = (String timeStr) {
      if (timeStr.isEmpty) return '';
      try {
        final parsed = DateTime.parse(timeStr);
        if (state.period == 'yearly') {
          return DateFormat('MM').format(parsed);
        } else if (state.period == 'monthly') {
          return DateFormat('dd').format(parsed);
        } else {
          return DateFormat('HH:mm').format(parsed);
        }
      } catch (e) {
        return timeStr;
      }
    };

    return SizedBox(
      height: 300,
      child: _ChartZoomWrapper(
        zoomPanBehavior: zoomPanBehavior,
        child: ChartContainer(
          legend: const Legend(
            isVisible: true,
            position: LegendPosition.bottom,
            iconHeight: 12,
            iconWidth: 12,
            overflowMode: LegendItemOverflowMode.wrap,
          ),
          primaryXAxis: CategoryAxis(
            axisLine: const AxisLine(width: 0),
            majorTickLines: const MajorTickLines(size: 0),
            labelStyle: const TextStyle(
              fontSize: 12,
              color: Color(0xFF666666),
            ),
            initialZoomFactor: initialFactor,
            initialZoomPosition: 1.0,
            axisLabelFormatter: (details) => ChartAxisLabel(
              labelFormatter(details.text),
              details.textStyle,
            ),
          ),
          primaryYAxis: NumericAxis(
            name: 'yAxisLeft',
            title: AxisTitle(
              text: '(kWh)',
              textStyle:
                  const TextStyle(fontSize: 12, color: Color(0xFF666666)),
              alignment: ChartAlignment.far,
            ),
            axisLine: const AxisLine(width: 0),
            majorTickLines: const MajorTickLines(size: 0),
            majorGridLines: MajorGridLines(
              width: 1,
              color: Colors.grey.withOpacity(0.2),
            ),
            labelStyle: const TextStyle(
              fontSize: 12,
              color: Color(0xFF666666),
            ),
          ),
          series: [
            ColumnSeries<DeviceBatteryGraphModel, String>(
              name: 'Charging',
              dataSource: data,
              xValueMapper: (d, _) => d.time ?? '',
              yValueMapper: (d, _) => d.batteryChg ?? 0.0,
              color: const Color(0xFF4C84FF),
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4), topRight: Radius.circular(4)),
            ),
            ColumnSeries<DeviceBatteryGraphModel, String>(
              name: 'Discharging',
              dataSource: data,
              xValueMapper: (d, _) => d.time ?? '',
              yValueMapper: (d, _) => d.batteryDischg ?? 0.0,
              color: const Color(0xFFA55EFA),
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4), topRight: Radius.circular(4)),
            ),
          ],
          zoomPanBehavior: zoomPanBehavior,
        ),
      ),
    );
  }
}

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
