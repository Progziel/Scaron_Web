

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';
import '../../../../core/styles/app_styles.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../core/widgets/app_indicator.dart';
import '../../../../data/models/plant_model/plant_over_view_graph_model.dart';
import '../../../logic/plant_management/plant_graph/plant_graph_cubit.dart';
import '../../../logic/plant_management/plant_graph/plant_graph_state.dart';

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
        final selectedTimePeriod = state is PlantOverviewLoaded ? state.selectedTimePeriod : 'day';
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
                    icon: const Icon(Icons.refresh, size: 20, color: Color(0xFF666666)),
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
                   AppLogger.info('Time period changed: $timePeriod, date: $date');
                  context.read<PlantGraphCubit>().updateTimePeriod(timePeriod, date);
                },
              ),
              const SizedBox(height: 20),
              if (state is PlantOverviewLoaded)
                _buildDataIndicators(state.totals)
              else if (state is PlantOverviewLoading)
                Center(child: const AppIndicator())
              else
                const SizedBox.shrink(), 
              const SizedBox(height: 20),
              if (state is PlantOverviewLoaded)
                _buildChart(state.data, state.selectedTimePeriod)
              else
                _buildChart([], selectedTimePeriod), 
              const SizedBox(height: 16),
              _buildDateSelector(context, state),
            ],
          ),
        );
      },
    );
  }

  Widget TimePeriodTabs({
    required String selectedTimePeriod,
    required Function(String, String) onTimePeriodChanged,
  }) {
    final tabs = [
      StringKeys.day,
      StringKeys.monthly,
      StringKeys.annual,
    ];
    final timePeriods = ['day', 'month', 'year'];
    final now = DateTime.now();

    return Row(
      children: List.generate(tabs.length, (index) {
        final isSelected = timePeriods[index] == selectedTimePeriod.toLowerCase();
         AppLogger.info('Tab $index: ${tabs[index]}, isSelected: $isSelected, selectedTimePeriod: $selectedTimePeriod');
        return GestureDetector(
          onTap: () {
            updateSelectedTab(index);
            String date;
            String timePeriod = timePeriods[index];
            if (timePeriod == 'day') {
              date = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
            } else if (timePeriod == 'month') {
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

  Widget _buildChart(List<PlantOverviewGraphModel> data, String timePeriod) {
    final types = [
      {'type': 'EPDay', 'name': StringKeys.pvText, 'color': const Color(0xFFFF9500)},
      {'type': 'ETDay', 'name': StringKeys.gridText, 'color': const Color(0xFF2196F3)},
      {'type': 'EFDay', 'name': StringKeys.load, 'color': const Color(0xFFE53935)},
      {'type': 'ELDay', 'name': StringKeys.generation, 'color': const Color(0xFF4CAF50)},
      {'type': 'EPDayper', 'name': StringKeys.battery, 'color': const Color(0xFF9C27B0)},
    ];

    List<CartesianSeries<PlantOverviewGraphDate, String>> series = [];
    if (data.isNotEmpty) {
      series = types.map((typeInfo) {
        final overview = data.firstWhere(
          (item) => item.type == typeInfo['type'],
          orElse: () => PlantOverviewGraphModel(date: []),
        );

        // Filter out items with null or empty dates
        final validDates = (overview.date ?? []).where((item) => 
          item.inDate != null && item.inDate!.isNotEmpty
        ).toList();
        
        return LineSeries<PlantOverviewGraphDate, String>(
          dataSource: validDates,
          xValueMapper: (PlantOverviewGraphDate data, _) => data.inDate ?? '',
          yValueMapper: (PlantOverviewGraphDate data, _) => data.pac?.toDouble() ?? 0,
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
    switch (timePeriod.toLowerCase()) {
      case 'day':
        labelFormatter = (String date) {
          if (date.isEmpty || date.trim().isEmpty) return '';
          try {
            final parsedDate = DateTime.parse(date);
            return DateFormat('MM/dd HH:mm').format(parsedDate); // e.g., 10/11 14:00
          } catch (e) {
            AppLogger.info('Error parsing date in day formatter: $date, error: $e');
            return date;
          }
        };
        break;
      case 'month':
        labelFormatter = (String date) {
          if (date.isEmpty || date.trim().isEmpty) return '';
          try {
            final parsedDate = DateTime.parse('$date-01');
            return DateFormat('MMM d').format(parsedDate); // e.g., Oct 1
          } catch (e) {
            AppLogger.info('Error parsing date in month formatter: $date, error: $e');
            return date;
          }
        };
        break;
      case 'year':
        labelFormatter = (String date) {
          if (date.isEmpty || date.trim().isEmpty) return '';
          try {
            final parsedDate = DateTime.parse('$date-01-01');
            return DateFormat('yyyy').format(parsedDate); // e.g., 2025
          } catch (e) {
            AppLogger.info('Error parsing date in year formatter: $date, error: $e');
            return date;
          }
        };
        break;
      default:
        labelFormatter = (String date) => date.isEmpty ? '' : date;
    }

    return SizedBox(
      height: 300, // Increased height for better interaction with zoom/pan
      child: SfCartesianChart(
        primaryXAxis: CategoryAxis(
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          labelStyle: const TextStyle(fontSize: 10, color: Color(0xFF666666)),
          labelRotation: 45,
          labelIntersectAction: AxisLabelIntersectAction.rotate45,
          maximumLabels: 6,
          axisLabelFormatter: (AxisLabelRenderDetails details) {
            return ChartAxisLabel(labelFormatter(details.text), details.textStyle);
          },
        ),
        primaryYAxis: NumericAxis(
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          majorGridLines: MajorGridLines(
            width: 1,
            color: Colors.grey.withOpacity(0.2),
            dashArray: <double>[3, 3],
          ),
          labelStyle: const TextStyle(fontSize: 10, color: Color(0xFF666666)),
        ),
        plotAreaBorderWidth: 0,
        series: series,
        zoomPanBehavior: ZoomPanBehavior(
          enablePinching: true,
          enablePanning: true,
          zoomMode: ZoomMode.x,
          enableDoubleTapZooming: true,
          enableSelectionZooming: true,
          enableMouseWheelZooming: true,
          enableDirectionalZooming: true
        ),
        trackballBehavior: TrackballBehavior(
          enable: true,
          activationMode: ActivationMode.singleTap,
          tooltipDisplayMode: TrackballDisplayMode.groupAllPoints,
          tooltipSettings: const InteractiveTooltip(
            enable: true,
            borderWidth: 0,
            color: AppColors.white
          ),
        ),
      ),
    );
  }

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
            return DateFormat('MM/dd').format(parsedDate); // e.g., 10/11
          } catch (e) {
            AppLogger.info('Error parsing date in date selector (day): $date, error: $e');
            return date;
          }
        };
        selectedItem = state.selectedDate;
      } else if (state.selectedTimePeriod.toLowerCase() == 'month') {
        items = List.generate(12, (index) {
          final date = DateTime(now.year, now.month - index);
          return "${date.year}-${date.month.toString().padLeft(2, '0')}";
        });
        labelFormatter = (String date) {
          if (date.isEmpty || date.trim().isEmpty) return '';
          try {
            final parsedDate = DateTime.parse('$date-01');
            return DateFormat('MMM yy').format(parsedDate); // e.g., Oct 2025
          } catch (e) {
            AppLogger.info('Error parsing date in date selector (month): $date, error: $e');
            return date;
          }
        };
        selectedItem = state.selectedDate;
      } else {
        items = List.generate(5, (index) => "${now.year - index}");
        labelFormatter = (String date) => date; // e.g., 2025
        selectedItem = state.selectedDate;
      }
    } else {
      items = ["${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}"];
      labelFormatter = (String date) {
        if (date.isEmpty || date.trim().isEmpty) return '';
        try {
          final parsedDate = DateTime.parse(date);
          return DateFormat('MM/dd').format(parsedDate); // e.g., 10/11
        } catch (e) {
          AppLogger.info('Error parsing date in date selector (default): $date, error: $e');
          return date;
        }
      };
      selectedItem = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    }

    return SizedBox(
      height: 40, // Fixed height for scrollable area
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
                    color: isSelected ? const Color(0xFFFF9500) : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? const Color(0xFFFF9500) : const Color(0xFFE0E0E0),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      labelFormatter(item),
                      style: AppStyles.body(
                        fontSize: 12,
                        color: isSelected ? Colors.white : const Color(0xFF666666),
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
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
}