import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/presentation/logic/activity_analytics/activity_analytics_cubit.dart';
import 'package:elios_app/presentation/logic/activity_analytics/activity_analytics_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:gap/gap.dart';

class ActivityOverTimeChart extends StatelessWidget {
  ActivityOverTimeChart({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityAnalyticsCubit, ActivityAnalyticsState>(
      builder: (context, state) {
        return Card(
          elevation: 4,
          color: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      StringKeys.activityOverTime,
                      style: TextStyle(
                        fontSize: 20,
                        color: Color(0xff4A4A68),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    EliosDropdown<String>(
                      width: 200,
                      height: 48,
                      items: [
                        StringKeys.yearlyText,
                        StringKeys.monthlyText,
                        StringKeys.weeklyText,
                      ],
                      onItemSelected: (item) {
                        // Map UI text to API period values
                        String period = 'MONTHLY';
                        if (item == StringKeys.yearlyText) {
                          period = 'YEARLY';
                        } else if (item == StringKeys.weeklyText) {
                          period = 'WEEKLY';
                        } else if (item == StringKeys.monthlyText) {
                          period = 'MONTHLY';
                        }
                        context.read<ActivityAnalyticsCubit>().changePeriod(period);
                      },
                      getLabel: (label) => label,
                    ),
                    Gap(10),
                  ],
                ),
                SizedBox(height: 12), // Reduced from 16
                Expanded(
                  child: state.isLoading
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : state.errorMessage != null
                          ? Center(
                              child: Text(
                                state.errorMessage!,
                                style: TextStyle(color: Colors.red),
                              ),
                            )
                          : state.analyticsData != null
                              ? _buildChart(state.analyticsData!)
                              : Center(
                                  child: Text('No data available'),
                                ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildChart(analyticsData) {
    final data = analyticsData.data;
    final maxValue = data.isNotEmpty 
        ? data.map((e) => e.count.toDouble()).reduce((a, b) => a > b ? a : b)
        : 100.0;
    final chartMaxY = (maxValue * 1.2).ceil().toDouble();

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: chartMaxY,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32, // Reduced from 38
              getTitlesWidget: (value, _) {
                if (value.toInt() < data.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 4), // Reduced from 6
                    child: Text(
                      data[value.toInt()].label,
                      style: TextStyle(
                        color: Colors.black.withOpacity(0.75),
                        fontSize: 12, // Reduced from 14
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }
                return Container();
              },
              interval: 1,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30, // Reduced from 36
              getTitlesWidget: (value, _) {
                if (value == 0 || value == chartMaxY * 0.5 || value == chartMaxY) {
                  return Text(
                    value.toInt().toString(),
                    style: TextStyle(
                      fontSize: 11, // Reduced from 13
                      color: Colors.grey.shade400,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }
                return Container();
              },
              interval: chartMaxY * 0.5,
            ),
          ),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.grey[300],
            strokeWidth: 1,
          ),
          horizontalInterval: chartMaxY * 0.5,
        ),
        borderData: FlBorderData(show: false),
        barGroups: List.generate(data.length, (i) {
          return BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: data[i].count.toDouble(),
                gradient: barGradient,
                width: 20, // Reduced from 24
                borderRadius: BorderRadius.circular(10), // Reduced from 12
                backDrawRodData: BackgroundBarChartRodData(
                  show: false,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  final barGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      Color(0xFFFFC371), // Peach
      Color(0xFFFF5F6D), // Orange-pink
    ],
  );
}