import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/status_indicator.dart';
import 'package:elios_app/presentation/view/alerts/components/alert_badge.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_cubit.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../core/styles/theme/app_color.dart';

class AlertsOverviewSection extends StatefulWidget {
  const AlertsOverviewSection({super.key});

  @override
  State<AlertsOverviewSection> createState() => _AlertsOverviewSectionState();
}

class _AlertsOverviewSectionState extends State<AlertsOverviewSection>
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
            alert.status.toLowerCase() == 'faults').length;

        final int warning = state.alerts.where((alert) =>
            alert.status.toLowerCase() == 'warning').length;

        final int total = state.alertsPaginate.totalCount;

        return EliosCommonCard(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      StringKeys.alertOverviewText,
                      style: AppStyles.subHeading(),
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
                            onTap: () => setState(() {
                              touchedIndex = touchedIndex == 0 ? -1 : 0;
                            }),
                            child: _alertRow(
                              StringKeys.inActive,
                              critical,
                              Colors.red,
                              Colors.red.shade50,
                              isSelected: touchedIndex == 0,
                            ),
                          ),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () => setState(() {
                              touchedIndex = touchedIndex == 1 ? -1 : 1;
                            }),
                            child: _alertRow(
                              StringKeys.active,
                              warning,
                              Colors.orange,
                              Colors.orange.shade50,
                              isSelected: touchedIndex == 1,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Right side: donut chart
                    Expanded(
                      child: SizedBox(
                        height: 160,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            PieChart(
                              PieChartData(
                                pieTouchData: PieTouchData(
                                  touchCallback:
                                      (FlTouchEvent event, pieTouchResponse) {
                                    setState(() {
                                      if (!event.isInterestedForInteractions ||
                                          pieTouchResponse == null ||
                                          pieTouchResponse.touchedSection ==
                                              null) {
                                        touchedIndex = -1;
                                        return;
                                      }

                                      final touchedSectionIndex =
                                          pieTouchResponse
                                              .touchedSection!
                                              .touchedSectionIndex;

                                      // Rebuild sections to validate index
                                      final sections = showingSections(
                                          critical, warning);
                                      if (touchedSectionIndex <
                                          sections.length) {
                                        touchedIndex =
                                            touchedIndex == touchedSectionIndex
                                                ? -1
                                                : touchedSectionIndex;
                                      } else {
                                        touchedIndex = -1;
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
                                  style: AppStyles.heading(
                                      color: AppColors.textBlack),
                                ),
                                Text(
                                  StringKeys.totalAlerts,
                                  style: AppStyles.subHeading2(),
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

  /// Fixed: Only include sections with value > 0
  /// Always return at least one section (prevents fl_chart crash)
  List<PieChartSectionData> showingSections(int critical, int warning) {
    final List<PieChartSectionData> sections = [];

    // Critical section (only if > 0)
    if (critical > 0) {
      final isTouched = touchedIndex == sections.length; // next index
      sections.add(
        PieChartSectionData(
          color: const Color(0xffFF7E7E),
          value: critical.toDouble(),
          title: '',
          radius: isTouched ? 45.0 : 40.0,
          titleStyle: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          badgeWidget: isTouched
              ? AlertBadge(
                  '$critical',
                  size: 65.0,
                  borderColor: const Color(0xffFF7E7E),
                )
              : null,
          titlePositionPercentageOffset: 0.55,
          badgePositionPercentageOffset: 0.98,
        ),
      );
    }

    // Warning section (only if > 0)
    if (warning > 0) {
      final isTouched = touchedIndex == sections.length;
      sections.add(
        PieChartSectionData(
          color: const Color(0xffFFCD79),
          value: warning.toDouble(),
          title: '',
          radius: isTouched ? 45.0 : 40.0,
          titleStyle: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          badgeWidget: isTouched
              ? AlertBadge(
                  '$warning',
                  size: 65.0,
                  borderColor: const Color(0xffFFCD79),
                )
              : null,
          titlePositionPercentageOffset: 0.55,
          badgePositionPercentageOffset: 0.98,
        ),
      );
    }

    // If no data → show placeholder
    if (sections.isEmpty) {
      return [
        PieChartSectionData(
          color: Colors.grey[300]!,
          value: 1,
          title: '',
          radius: 40.0,
        ),
      ];
    }

    return sections;
  }

  Widget _alertRow(String label, int count, Color dotColor, Color bgColor,
      {bool isSelected = false}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: isSelected ? dotColor.withOpacity(0.1) : const Color(0xffF4F4F4),
        borderRadius: BorderRadius.circular(8),
        border: isSelected ? Border.all(color: dotColor, width: 1) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          StatusIndicator(
            label: label,
            dotColor: dotColor,
            bgColor: bgColor,
            textStyle: AppStyles.body(fontWeight: FontWeight.normal),
          ),
          Text(
            "$count",
            style: AppStyles.subHeading(
              color: isSelected ? dotColor : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}