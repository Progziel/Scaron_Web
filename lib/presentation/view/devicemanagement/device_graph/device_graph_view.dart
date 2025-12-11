
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../core/styles/app_styles.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../core/utils/conversion_utils.dart';
import '../../../../core/widgets/app_indicator.dart';
import '../../../../data/models/device_model/device_graph_model.dart';
import '../../../logic/device_detail/device_graph/device_graph_cubit.dart';
import '../../../logic/device_detail/device_graph/device_graph_state.dart';
import 'zoom_button.dart';

class DeviceGraphCard extends StatelessWidget {
  const DeviceGraphCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceGraphCubit, DeviceGraphState>(
      builder: (context, state) {
        AppLogger.info('OperatingDataCard state: $state');
        final selectedTimePeriod = state.selectedTimePeriod;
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
                    style: AppStyles.subHeading2(),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      Icons.refresh,
                      size: 20,
                      color: Color(0xFF666666),
                    ),
                    onPressed: () {
                      context.read<DeviceGraphCubit>().init();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TimePeriodTabs(
                selectedTimePeriod: selectedTimePeriod,
                onTimePeriodChanged: (timePeriod, date) {
                  AppLogger.info(
                    'Time period changed: $timePeriod, date: $date',
                  );
                  context.read<DeviceGraphCubit>().updateTimePeriod(
                        timePeriod,
                        date,
                      );
                },
              ),
              const SizedBox(height: 20),
                          if (state.status == DeviceGraphStatus.loaded)
                            _buildDataIndicators(state.totals, state)
                          else if (state.status == DeviceGraphStatus.loading)
                            const Center(child: AppIndicator())
                          else
                            const SizedBox.shrink(),
              const SizedBox(height: 20),
              _buildChart(context, state),
              const SizedBox(height: 16),
              if (state.selectedTimePeriod != 'total')
                _buildDateSelector(context, state),
            ],
          ),
        );
      },
    );
  }

  // --------------------------------------------------------------
  // Time-period tabs
  // --------------------------------------------------------------
  Widget TimePeriodTabs({
    required String selectedTimePeriod,
    required Function(String, String) onTimePeriodChanged,
  }) {
    final tabs = [StringKeys.day, StringKeys.monthly, StringKeys.annual];
    final timePeriods = ['day', 'month', 'year'];
    final now = DateTime.now();

    int selectedIndex = timePeriods.indexWhere(
      (period) => period == selectedTimePeriod.toLowerCase(),
    );
    if (selectedIndex == -1) selectedIndex = 0;

    return Row(
      children: List.generate(tabs.length, (index) {
        final isSelected = index == selectedIndex;
        return GestureDetector(
          onTap: () {
            String date;
            final timePeriod = timePeriods[index];
            if (timePeriod == 'day') {
              date =
                  "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
            } else if (timePeriod == 'month') {
              date = "${now.year}-${now.month.toString().padLeft(2, '0')}";
            } else if (timePeriod == 'year') {
              date = "${now.year}";
            } else {
              date = "";
            }
            onTimePeriodChanged(timePeriod, date);
          },
          child: Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _buildTabButton(tabs[index], isSelected),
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
          color: isSelected ? const Color(0xFFFF9500) : const Color(0xFF666666),
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }

  // --------------------------------------------------------------
  // Data indicators (PV, Grid, Load …)
  // --------------------------------------------------------------
  Widget _buildDataIndicators(Map<String, double> totals, DeviceGraphState state) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildDataIndicator(
                StringKeys.pvText,
                ConversionUtils.formatPower(totals['Production']),
                const Color(0xFFFF9500),
                'Production',
                state.visibleSeries.contains('Production'),
                (context) {
                  context.read<DeviceGraphCubit>().showOnlySeries('Production');
                },
              ),
            ),
            Expanded(
              child: _buildDataIndicator(
                StringKeys.gridText,
                ConversionUtils.formatPower(totals['powerGrid']),
                const Color(0xFF2196F3),
                'powerGrid',
                state.visibleSeries.contains('powerGrid'),
                (context) {
                  context.read<DeviceGraphCubit>().showOnlySeries('powerGrid');
                },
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
                ConversionUtils.formatPower(totals['Consumption']),
                const Color(0xFFE53935),
                'Consumption',
                state.visibleSeries.contains('Consumption'),
                (context) {
                  context.read<DeviceGraphCubit>().showOnlySeries('Consumption');
                },
              ), 
            ),
            Expanded(
              child: _buildDataIndicator(
                StringKeys.generation,
                ConversionUtils.formatPower(totals['ConsumedDirectly']),
                const Color(0xFF4CAF50),
                'ConsumedDirectly',
                state.visibleSeries.contains('ConsumedDirectly'),
                (context) {
                  context.read<DeviceGraphCubit>().showOnlySeries('ConsumedDirectly');
                },
              ),
            ),
          ],
        ),
        // Battery indicator removed
      ],
    );
  }

  Widget _buildDataIndicator(
    String label,
    String value,
    Color color,
    String seriesKey,
    bool isVisible,
    Function(BuildContext) onTap,
  ) {
    return Builder(
      builder: (context) => InkWell(
        onTap: () => onTap(context),
        child: Opacity(
          opacity: isVisible ? 1.0 : 0.4,
          child: Row(
            children: [
              Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text('$label: ', style: AppStyles.body()),
              Text(
                value,
                style: AppStyles.body(color: AppColors.textBlack),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------------------
  // CHART – **ZOOM FIXED**
  // --------------------------------------------------------------
  Widget _buildChart(BuildContext context, DeviceGraphState state) {
    final data = state.data ?? [];
    final timePeriod = state.selectedTimePeriod;
    final visibleSeries = state.visibleSeries;
    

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
      // Battery (purple) line removed - hidden
    ];

    // Filter series based on visibleSeries
    final filteredTypes = types.where((typeInfo) {
      return visibleSeries.contains(typeInfo['key'] as String);
    }).toList();

    // Use BarSeries for month/year, LineSeries for day
    final isBarChart = timePeriod.toLowerCase() == 'month' || timePeriod.toLowerCase() == 'year';
    
    final series = filteredTypes.map((typeInfo) {
      if (isBarChart) {
        return ColumnSeries<DeviceGraphModel, String>(
          dataSource: data,
          xValueMapper: (d, _) => d.timeLabel,
          yValueMapper: (d, _) =>
              (typeInfo['yMapper'] as double Function(DeviceGraphModel))(d),
          name: typeInfo['name'] as String,
          color: typeInfo['color'] as Color,
          width: 0.6,
          spacing: 0.1,
        );
      } else {
        return LineSeries<DeviceGraphModel, String>(
          dataSource: data,
          xValueMapper: (d, _) => d.timeLabel,
          yValueMapper: (d, _) =>
              (typeInfo['yMapper'] as double Function(DeviceGraphModel))(d),
          name: typeInfo['name'] as String,
          color: typeInfo['color'] as Color,
          width: 2,
          markerSettings: const MarkerSettings(
            isVisible: false,
          ),
        );
      }
    }).toList();

    // ---------- X-axis label formatter (Locale-aware) ----------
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
          try {
            // For month view, date is the day number (1-31)
            final dayNum = int.tryParse(date) ?? 0;
            if (dayNum > 0 && dayNum <= 31) {
              // Use locale-aware day formatting
              final dateObj = DateTime(DateTime.now().year, DateTime.now().month, dayNum);
              return DateFormat('d', locale.toString()).format(dateObj);
            }
            return date;
          } catch (_) {
            return date;
          }
        };
        break;
      case 'year':
        labelFormatter = (date) {
          try {
            // For year view, date is the month number (1-12)
            final monthNum = int.tryParse(date) ?? 0;
            if (monthNum > 0 && monthNum <= 12) {
              // Use locale-aware month formatting
              final dateObj = DateTime(DateTime.now().year, monthNum);
              return DateFormat('MMM', locale.toString()).format(dateObj);
            }
            return date;
          } catch (_) {
            return date;
          }
        };
        break;
      default:
        labelFormatter = (date) => date;
    }

    // ---------- No data ----------
    if (data.isEmpty) {
      return const SizedBox(
        height: 300,
        child: Center(child: Text(StringKeys.noChartsDataAvailable)),
      );
    }

    // ---------- ZOOM BEHAVIOR (created **once**) ----------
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
        // ---- Zoom buttons ----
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

        // ---- Chart + mouse-wheel handling ----
        SizedBox(
          height: 300,
          child: _ChartZoomWrapper(
            zoomPanBehavior: zoomPanBehavior,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                labelStyle:
                    const TextStyle(fontSize: 12, color: Color(0xFF666666)),
                labelRotation: 45,
                labelIntersectAction: AxisLabelIntersectAction.rotate45,
                maximumLabels: 6,
                axisLabelFormatter: (details) {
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
                    const TextStyle(fontSize: 14, color: Color(0xFF666666)),
              ),
              plotAreaBorderWidth: 0,
              series: series,
              zoomPanBehavior: zoomPanBehavior, // <-- same instance
              trackballBehavior: TrackballBehavior(
                enable: true,
                activationMode: ActivationMode.singleTap,
                tooltipDisplayMode: TrackballDisplayMode.groupAllPoints,
                tooltipSettings: const InteractiveTooltip(
                  enable: true,
                  borderWidth: 0,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------------------
  // Date selector (day / month / year)
  // --------------------------------------------------------------
  Widget _buildDateSelector(BuildContext context, DeviceGraphState state) {
    final now = DateTime.now();
    List<String> items = [];
    String selectedItem = '';
    String Function(String) labelFormatter = (s) => s;

    if (state.status == DeviceGraphStatus.loaded) {
      final period = state.selectedTimePeriod.toLowerCase();

      if (period == 'day') {
        items = List.generate(7, (i) {
          final d = now.subtract(Duration(days: i));
          return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
        });
        labelFormatter = (s) {
          try {
            final locale = Localizations.localeOf(context);
            return DateFormat('MM/dd', locale.toString()).format(DateTime.parse(s));
          } catch (_) {
            return s;
          }
        };
        selectedItem = state.selectedDate;
      } else if (period == 'month') {
        items = List.generate(12, (i) {
          final d = DateTime(now.year, now.month - i);
          return "${d.year}-${d.month.toString().padLeft(2, '0')}";
        });
        labelFormatter = (s) {
          try {
            final locale = Localizations.localeOf(context);
            return DateFormat('MMM yy', locale.toString()).format(DateTime.parse('$s-01'));
          } catch (_) {
            return s;
          }
        };
        selectedItem = state.selectedDate;
      } else if (period == 'year') {
        items = List.generate(5, (i) => "${now.year - i}");
        labelFormatter = (s) => s;
        selectedItem = state.selectedDate;
      }
    } else {
      // loading / error – show today
      final today =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
      items = [today];
      selectedItem = today;
    }

    if (items.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 40,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(items.length, (i) {
            final item = items[i];
            final isSelected = item == selectedItem;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () {
                  if (state.status == DeviceGraphStatus.loaded) {
                    AppLogger.info('Date selected: $item');
                    context.read<DeviceGraphCubit>().updateTimePeriod(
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
                        fontSize: 14,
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