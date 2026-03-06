import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../core/widgets/chart/chart_container.dart';
import 'package:intl/intl.dart';
import '../../../../core/styles/app_styles.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../core/widgets/app_indicator.dart';
import '../../../../data/models/plant_model/plant_over_view_graph_model.dart';
import '../../../logic/plant_management/plant_graph/plant_graph_cubit.dart';
import '../../../logic/plant_management/plant_graph/plant_graph_state.dart';
import '../../devicemanagement/device_graph/zoom_button.dart';

class PlantOverViewGraph extends StatelessWidget {
  final void Function(int) updateSelectedTab;
  final bool Function(int) isSelectedTab;
  final String memberId;
  final String autoGroupId;

  const PlantOverViewGraph({
    super.key,
    required this.updateSelectedTab,
    required this.isSelectedTab,
    required this.memberId,
    required this.autoGroupId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantGraphCubit, PlantGraphState>(
      builder: (context, state) {
        AppLogger.info('PlantOverViewGraph state: $state');
        final selectedTimePeriod =
            state is PlantOverviewLoaded ? state.selectedTimePeriod : 'day';
        AppLogger.info('Selected time period in build: $selectedTimePeriod');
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
                    icon: const Icon(Icons.refresh,
                        size: 20, color: Color(0xFF666666)),
                    onPressed: () {
                      context.read<PlantGraphCubit>().init();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TimePeriodTabs(
                selectedTimePeriod: selectedTimePeriod,
                onTimePeriodChanged: (timePeriod, date) {
                  AppLogger.info(
                      'Time period changed: $timePeriod, date: $date');
                  context
                      .read<PlantGraphCubit>()
                      .updateTimePeriod(timePeriod, date);
                },
              ),
              const SizedBox(height: 20),
              if (state is PlantOverviewLoaded)
                _buildDataIndicators(state.totals)
              else if (state is PlantOverviewLoading)
                const Center(child: AppIndicator())
              else
                const SizedBox.shrink(),
              const SizedBox(height: 20),
              if (state is PlantOverviewLoaded)
                _ZoomableChart(
                    data: state.data, timePeriod: state.selectedTimePeriod)
              else
                _ZoomableChart(data: [], timePeriod: selectedTimePeriod),
              const SizedBox(height: 16),
              _buildDateSelector(context, state),
            ],
          ),
        );
      },
    );
  }

  // -----------------------------------------------------------------------
  //  All your original helper widgets (TimePeriodTabs, _buildTabButton, …)
  // -----------------------------------------------------------------------
  Widget TimePeriodTabs({
    required String selectedTimePeriod,
    required Function(String, String) onTimePeriodChanged,
  }) {
    final tabs = [
      StringKeys.day,
      StringKeys.monthly,
      StringKeys.annual,
    ];
    final timePeriods = [StringKeys.day, StringKeys.monthly, StringKeys.annual];
    final now = DateTime.now();

    return Row(
      children: List.generate(tabs.length, (index) {
        final isSelected =
            timePeriods[index] == selectedTimePeriod.toLowerCase();
        AppLogger.info(
            'Tab $index: ${tabs[index]}, isSelected: $isSelected, selectedTimePeriod: $selectedTimePeriod');
        return GestureDetector(
          onTap: () {
            updateSelectedTab(index);
            String date;
            String timePeriod = timePeriods[index];
            if (timePeriod == StringKeys.day) {
              date =
                  "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
            } else if (timePeriod == StringKeys.monthly) {
              date = "${now.year}-${now.month.toString().padLeft(2, '0')}";
            } else {
              date = "${now.year}";
            }
            onTimePeriodChanged(timePeriod, date);
          },
          child: Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _buildTabButton(
              tabs[index],
              isSelected,
            ),
          ),
        );
      }),
    );
  }

  Widget _buildTabButton(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFFFF9500).withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? const Color(0xFFFF9500) : const Color(0xFFE0E0E0),
        ),
      ),
      child: Text(
        text,
        style: AppStyles.body(
          fontSize: 12,
          color: isSelected ? const Color(0xFFFF9500) : const Color(0xFF666666),
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildDataIndicators(Map<String, double> totals) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildDataIndicator(
                StringKeys.pvText,
                '${totals['EPDay']?.toStringAsFixed(2) ?? 0}kW',
                const Color(0xFFFF9500),
              ),
            ),
            Expanded(
              child: _buildDataIndicator(
                StringKeys.gridText,
                '${totals['ETDay']?.toStringAsFixed(2) ?? 0}kW',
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
                StringKeys.load,
                '${totals['EFDay']?.toStringAsFixed(2) ?? 0}kW',
                const Color(0xFFE53935),
              ),
            ),
            Expanded(
              child: _buildDataIndicator(
                StringKeys.generation,
                '${totals['ELDay']?.toStringAsFixed(2) ?? 0}kW',
                const Color(0xFF4CAF50),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildDataIndicator(
          StringKeys.battery,
          '${totals['EPDayper']?.toStringAsFixed(2) ?? 0}kW',
          const Color(0xFF9C27B0),
          isFullWidth: true,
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
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: AppStyles.body(fontSize: 12, color: const Color(0xFF666666)),
        ),
        Text(
          value,
          style: AppStyles.body(
            fontSize: 12,
            color: const Color(0xFF1A1A1A),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // -----------------------------------------------------------------------
  //  NEW STATEFUL CHART (keeps the same ZoomPanBehavior instance)
  // -----------------------------------------------------------------------
  Widget _ZoomableChart({
    required List<PlantOverviewGraphModel> data,
    required String timePeriod,
  }) {
    return _ZoomableChartStateful(data: data, timePeriod: timePeriod);
  }
}

// ---------------------------------------------------------------------------
//  Stateful part – **do not rename** any of the original helpers below
// ---------------------------------------------------------------------------
class _ZoomableChartStateful extends StatefulWidget {
  final List<PlantOverviewGraphModel> data;
  final String timePeriod;

  const _ZoomableChartStateful({
    required this.data,
    required this.timePeriod,
  });

  @override
  State<_ZoomableChartStateful> createState() => _ZoomableChartState();
}

class _ZoomableChartState extends State<_ZoomableChartStateful> {
  late final ZoomPanBehavior _zoomPanBehavior;

  @override
  void initState() {
    super.initState();
    _zoomPanBehavior = ZoomPanBehavior(
      enablePinching: true,
      enablePanning: true,
      zoomMode: ZoomMode.x,
      enableDoubleTapZooming: true,
      enableSelectionZooming: true,
      enableMouseWheelZooming: true,
      enableDirectionalZooming: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final types = [
      {
        'type': 'EPDay',
        'name': StringKeys.pvText,
        'color': const Color(0xFFFF9500)
      },
      {
        'type': 'ETDay',
        'name': StringKeys.gridText,
        'color': const Color(0xFF2196F3)
      },
      {
        'type': 'EFDay',
        'name': StringKeys.load,
        'color': const Color(0xFFE53935)
      },
      {
        'type': 'ELDay',
        'name': StringKeys.generation,
        'color': const Color(0xFF4CAF50)
      },
      {
        'type': 'EPDayper',
        'name': StringKeys.battery,
        'color': const Color(0xFF9C27B0)
      },
    ];

    List<CartesianSeries<PlantOverviewGraphDate, String>> series = [];
    if (widget.data.isNotEmpty) {
      series = types.map((typeInfo) {
        final overview = widget.data.firstWhere(
          (item) {
            final expectedType = typeInfo['type'] as String;
            final responseType = item.type ?? '';
            if (expectedType.contains('per')) {
              return responseType.startsWith('EP') &&
                  responseType.contains('per');
            }
            return responseType.startsWith(expectedType.substring(0, 2)) &&
                !responseType.contains('per');
          },
          orElse: () => PlantOverviewGraphModel(date: []),
        );

        final validDates = (overview.date ?? [])
            .where((item) => item.inDate != null && item.inDate!.isNotEmpty)
            .toList();

        return LineSeries<PlantOverviewGraphDate, String>(
          dataSource: validDates,
          xValueMapper: (data, _) => data.inDate ?? '',
          yValueMapper: (data, _) => data.pac?.toDouble() ?? 0,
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
    }

    String Function(String) labelFormatter;
    switch (widget.timePeriod.toLowerCase()) {
      case 'day':
        labelFormatter = (String date) {
          if (date.isEmpty || date.trim().isEmpty) return '';
          try {
            final parsedDate = DateTime.parse(date);
            return DateFormat('MM/dd HH:mm').format(parsedDate);
          } catch (e) {
            AppLogger.info(
                'Error parsing date in day formatter: $date, error: $e');
            return date;
          }
        };
        break;
      case 'month':
      case 'monthly':
        labelFormatter = (String date) {
          if (date.isEmpty || date.trim().isEmpty) return '';
          try {
            final parsedDate = DateTime.tryParse(date) ??
                DateTime.tryParse('${DateTime.now().year}-$date-01') ??
                DateTime.parse('$date-01');
            return DateFormat('MMM d').format(parsedDate);
          } catch (e) {
            AppLogger.info(
                'Error parsing date in month formatter: $date, error: $e');
            return date;
          }
        };
        break;
      case 'year':
      case 'annual':
        labelFormatter = (String date) {
          if (date.isEmpty || date.trim().isEmpty) return '';
          try {
            final parsedDate = DateTime.tryParse(date) ??
                DateTime.tryParse('$date-01-01') ??
                DateTime.now();
            return DateFormat('yyyy').format(parsedDate);
          } catch (e) {
            AppLogger.info(
                'Error parsing date in year formatter: $date, error: $e');
            return date;
          }
        };
        break;
      default:
        labelFormatter = (String date) => date.isEmpty ? '' : date;
    }

    if (widget.data.isEmpty || series.isEmpty) {
      return const SizedBox(
        height: 300,
        child: Center(
          child: Text(
            StringKeys.noChartsDataAvailable,
            style: TextStyle(color: Color(0xFF666666)),
          ),
        ),
      );
    }

    return Column(
      children: [
        // === ZOOM BUTTONS ===
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ZoomButton(
                icon: Icons.add,
                tooltip: "Zoom In",
                onTap: () {
                  AppLogger.info('Plant Graph: Zoom In tapped');
                  _zoomPanBehavior.zoomIn();
                },
              ),
              const SizedBox(width: 8),
              ZoomButton(
                icon: Icons.remove,
                tooltip: "Zoom Out",
                onTap: () {
                  AppLogger.info('Plant Graph: Zoom Out tapped');
                  _zoomPanBehavior.zoomOut();
                },
              ),
              const SizedBox(width: 8),
              ZoomButton(
                icon: Icons.center_focus_strong_outlined,
                tooltip: "Reset Zoom",
                onTap: () {
                  AppLogger.info('Plant Graph: Reset Zoom tapped');
                  _zoomPanBehavior.reset();
                },
              ),
            ],
          ),
        ),

        // === CHART WITH MOUSE WHEEL ZOOM ===
        SizedBox(
          height: 300,
          child: Listener(
            onPointerSignal: (PointerSignalEvent event) {
              if (event is PointerScrollEvent) {
                final delta = event.scrollDelta.dy;
                if (delta > 0) {
                  _zoomPanBehavior.zoomOut();
                } else if (delta < 0) {
                  _zoomPanBehavior.zoomIn();
                }
              }
            },
            child: ChartContainer(
              primaryXAxis: CategoryAxis(
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                labelStyle:
                    const TextStyle(fontSize: 10, color: Color(0xFF666666)),
                labelRotation: 45,
                labelIntersectAction: AxisLabelIntersectAction.rotate45,
                maximumLabels: 6,
                axisLabelFormatter: (AxisLabelRenderDetails details) {
                  return ChartAxisLabel(
                    labelFormatter(details.text),
                    details.textStyle,
                  );
                },
              ),
              primaryYAxis: NumericAxis(
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                majorGridLines: MajorGridLines(
                  width: 1,
                  color: Colors.grey.withOpacity(0.2),
                  dashArray: const <double>[3, 3],
                ),
                labelStyle:
                    const TextStyle(fontSize: 10, color: Color(0xFF666666)),
              ),
              series: series,
              zoomPanBehavior: _zoomPanBehavior,
            ),
          ),
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------
//  ORIGINAL _buildDateSelector (unchanged)
// -----------------------------------------------------------------------
Widget _buildDateSelector(BuildContext context, PlantGraphState state) {
  final now = DateTime.now();
  List<String> items;
  String selectedItem;
  String Function(String) labelFormatter;

  if (state is PlantOverviewLoaded) {
    if (state.selectedTimePeriod.toLowerCase() == 'day') {
      items = List.generate(7, (index) {
        final date = now.subtract(Duration(days: index));
        return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
      });
      labelFormatter = (String date) {
        if (date.isEmpty || date.trim().isEmpty) return '';
        try {
          final parsedDate = DateTime.parse(date);
          return DateFormat('MM/dd').format(parsedDate);
        } catch (e) {
          AppLogger.info(
              'Error parsing date in date selector (day): $date, error: $e');
          return date;
        }
      };
      selectedItem = state.selectedDate;
    } else if (state.selectedTimePeriod.toLowerCase() == 'month' ||
        state.selectedTimePeriod.toLowerCase() == 'monthly') {
      items = List.generate(12, (index) {
        final date = DateTime(now.year, now.month - index);
        return "${date.year}-${date.month.toString().padLeft(2, '0')}";
      });
      labelFormatter = (String date) {
        if (date.isEmpty || date.trim().isEmpty) return '';
        try {
          final parsedDate = DateTime.tryParse(date) ??
              DateTime.tryParse('$date-01') ??
              DateTime.now();
          return DateFormat('MMM yy').format(parsedDate);
        } catch (e) {
          AppLogger.info(
              'Error parsing date in date selector (month): $date, error: $e');
          return date;
        }
      };
      selectedItem = state.selectedDate;
    } else {
      items = List.generate(5, (index) => "${now.year - index}");
      labelFormatter = (String date) => date;
      selectedItem = state.selectedDate;
    }
  } else {
    items = [
      "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}"
    ];
    labelFormatter = (String date) {
      if (date.isEmpty || date.trim().isEmpty) return '';
      try {
        final parsedDate = DateTime.parse(date);
        return DateFormat('MM/dd').format(parsedDate);
      } catch (e) {
        AppLogger.info(
            'Error parsing date in date selector (default): $date, error: $e');
        return date;
      }
    };
    selectedItem =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
  }

  return SizedBox(
    height: 40,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isSelected = item == selectedItem;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                if (state is PlantOverviewLoaded) {
                  AppLogger.info('Date selected: $item');
                  context.read<PlantGraphCubit>().updateTimePeriod(
                        state.selectedTimePeriod,
                        item,
                      );
                }
              },
              child: Container(
                width: 60,
                height: 32,
                decoration: BoxDecoration(
                  color:
                      isSelected ? const Color(0xFFFF9500) : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFFFF9500)
                        : const Color(0xFFE0E0E0),
                  ),
                ),
                child: Center(
                  child: Text(
                    labelFormatter(item),
                    style: AppStyles.body(
                      fontSize: 12,
                      color:
                          isSelected ? Colors.white : const Color(0xFF666666),
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    ),
  );
}
