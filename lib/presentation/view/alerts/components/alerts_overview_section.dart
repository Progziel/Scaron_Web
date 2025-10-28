import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/status_indicator.dart';
import 'package:elios_app/presentation/view/alerts/components/alert_badge.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_cubit.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';


class AlertsOverviewSection extends StatefulWidget {
  const AlertsOverviewSection({super.key});

  @override
  State<AlertsOverviewSection> createState() =>
      _AlertsOverviewSectionState();
}

class _AlertsOverviewSectionState
    extends State<AlertsOverviewSection>
    with TickerProviderStateMixin {
  int touchedIndex = -1;


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardAlertCubit, DashboardAlertState>(
      builder: (context, state) {
        // Calculate counts from API data
        final int critical = state.alerts.where((alert) => 
          alert.status.toLowerCase() == 'critical' || 
          alert.status.toLowerCase() == 'fault' ||
          alert.status.toLowerCase() == 'faults'
        ).length;
        final int warning = state.alerts.where((alert) => 
          alert.status.toLowerCase() == 'warning'
        ).length;
        final int total = state.alertsPaginate.totalCount;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              Row(
              children: [
                Text(
                  StringKeys.alertOverviewText,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Color(0xff4A4A68),
                        fontSize: 20,
                      ),
                ),
              
              ],
            ),
            const SizedBox(height: 36),
            Row(
              children: [
                /// Left side: alert list
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => touchedIndex = touchedIndex == 0 ? -1 : 0),
                        child: _alertRow(StringKeys.ciriticalText, critical, Colors.red, Colors.red.shade50, 
                            isSelected: touchedIndex == 0),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => setState(() => touchedIndex = touchedIndex == 1 ? -1 : 1),
                        child: _alertRow(StringKeys.warningText, warning, Colors.orange, Colors.orange.shade50,
                            isSelected: touchedIndex == 1),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: 160,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            pieTouchData: PieTouchData(
                              touchCallback: (FlTouchEvent event, pieTouchResponse) {
                                setState(() {
                                  if (!event.isInterestedForInteractions ||
                                      pieTouchResponse == null ||
                                      pieTouchResponse.touchedSection == null) {
                                    touchedIndex = -1;
                                    return;
                                  }
                                  final touchedSectionIndex = pieTouchResponse
                                      .touchedSection!.touchedSectionIndex;
                                  if (touchedIndex == touchedSectionIndex) {
                                    touchedIndex = -1; // Deselect if already selected
                                  } else {
                                    touchedIndex = touchedSectionIndex;
                                  }
                                });
                              },
                            ),
                            sectionsSpace: 2,
                            centerSpaceRadius: 60,
                            startDegreeOffset: -90,
                            sections: showingSections(critical, warning),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "$total",
                              style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff1C1C1E)),
                            ),
                            const Text(
                              StringKeys.totalAlerts,
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xff9E9E9E),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
      },
    );
  }

  List<PieChartSectionData> showingSections(int critical, int warning) {
    return List.generate(2, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 16.0 : 14.0;
      final radius = isTouched ? 45.0 : 40.0;
      final widgetSize = isTouched ? 65.0 : 60.0;

      switch (i) {
        case 0:
          return PieChartSectionData(
            color: Color(0xffFF7E7E),
            value: critical.toDouble(),
            title: '',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            badgeWidget: isTouched ? AlertBadge(
              '$critical',
              size: widgetSize,
              borderColor: Color(0xffFF7E7E),
            ) : null,
            titlePositionPercentageOffset: 0.55,
            badgePositionPercentageOffset: .98,
          );
        case 1:
          return PieChartSectionData(
            color: Color(0xffFFCD79),
            value: warning.toDouble(),
            title: '',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            badgeWidget: isTouched ? AlertBadge(
              '$warning',
              size: widgetSize,
              borderColor: Color(0xffFFCD79),
            ) : null,
            titlePositionPercentageOffset: 0.55,
            badgePositionPercentageOffset: .98,
          );
        default:
          throw Error();
      }
    });
  }

  Widget _alertRow(String label, int count, Color dotColor, Color bgColor, {bool isSelected = false}) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: isSelected ? dotColor.withOpacity(0.1) : Color(0xffF4F4F4),
        borderRadius: BorderRadius.circular(8),
        border: isSelected ? Border.all(color: dotColor, width: 1) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          StatusIndicator(label: label, dotColor: dotColor, bgColor: bgColor),
          Text(
            "$count",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? dotColor : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
