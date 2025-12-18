import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/status_indicator.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/logic/home/side_panel/side_panel_cubit.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/app_images.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/elios_common_card.dart';
import '../../../../core/widgets/elios_png_asset.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_cubit.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_state.dart';
import '../../../../core/widgets/shimmer/table_shimmer.dart';

class DashboardAlertsOverviewSection extends StatefulWidget {
  const DashboardAlertsOverviewSection({super.key});

  @override
  State<DashboardAlertsOverviewSection> createState() =>
      _DashboardAlertsOverviewSectionState();
}

class _DashboardAlertsOverviewSectionState
    extends State<DashboardAlertsOverviewSection>
    with TickerProviderStateMixin {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardAlertCubit, DashboardAlertState>(
      builder: (context, state) {
        // Show shimmer when loading and no cached data
        if (state.isLoading && state.alertsPaginate.getCachedData().isEmpty) {
          return const AlertOverviewShimmer();
        }

        // Use live data counts
        final int critical = state.alerts.where((alert) =>
            alert.status.toLowerCase() == StringKeys.criticalText.toLowerCase() ||
            alert.status.toLowerCase() == StringKeys.fault.toLowerCase() ||
            alert.status.toLowerCase() == StringKeys.faultsText.toLowerCase()).length; 

        final int warning = state.alerts.where((alert) =>
            alert.status.toLowerCase() == StringKeys.warningText.toLowerCase()).length; 
        final int total = state.alertsPaginate.totalCount;

        return EliosCommonCard(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Row(
                  children: [
                    Text(
                      StringKeys.alertOverviewText,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff4A4A68),
                            fontSize: 20,
                          ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        context.read<SidePanelCubit>().setSelectedIndex(
                              4,
                              context,
                              RouteName.alerts,
                            );
                      },
                      child: Row(
                        children: [
                          const Text(
                            StringKeys.viewAll,
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          EliosPngAsset(image: AppImages.arrowTo),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
          
                /// Content Row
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
          
                                      // Rebuild sections to know actual mapping
                                      final sections =
                                          _dashboardShowingSections(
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
                                sections:
                                    _dashboardShowingSections(critical, warning),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "$total",
                                  style: AppStyles.heading2(
                                  color: AppColors.textBlack
                                  ),
                                ),
                                 Text(
                                  StringKeys.totalAlerts,
                                  style: AppStyles.body2(
                                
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

  /// Fixed: Only include sections with value > 0
  /// Always return at least one section (prevents fl_chart crash)
  List<PieChartSectionData> _dashboardShowingSections(
      int critical, int warning) {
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
              ? _Badge(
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
              ? _Badge(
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
          StatusIndicator(label: label, dotColor: dotColor, bgColor: bgColor),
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

class _Badge extends StatelessWidget {
  const _Badge(
    this.svgAsset, {
    required this.size,
    required this.borderColor,
  });

  final String svgAsset;
  final double size;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: PieChart.defaultDuration,
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.5),
            offset: const Offset(3, 3),
            blurRadius: 3,
          ),
        ],
      ),
      padding: EdgeInsets.all(size * .15),
      child: Center(
        child: Text(
          svgAsset,
          style: TextStyle(
            fontSize: size * 0.3,
            fontWeight: FontWeight.bold,
            color: borderColor,
          ),
        ),
      ),
    );
  }
}