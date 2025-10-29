import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/status_indicator.dart';
import 'package:elios_app/data/models/states_activity_model.dart';
import 'package:elios_app/presentation/logic/states_activity/states_activity_cubit.dart';
import 'package:elios_app/presentation/logic/states_activity/states_activity_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:gap/gap.dart';

class StatesActivityChart extends StatelessWidget {
  const StatesActivityChart({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StatesActivityCubit, StatesActivityState>(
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
                Text(
                  StringKeys.statesActivityText,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12), // Reduced from 16
                Expanded(
                  child: Row(
                    children: [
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
                                : state.statesActivityData != null
                                    ? _buildActivityRows(state.statesActivityData!)
                                    : Center(
                                        child: Text('No data available'),
                                      ),
                      ),
                      Gap(8), // Reduced from 10
                      Expanded(
                        child: SizedBox(
                          height: 100, // Reduced from 120
                          child: state.isLoading
                              ? Center(child: CircularProgressIndicator())
                              : state.errorMessage != null
                                  ? Center(
                                      child: Text(
                                        state.errorMessage!,
                                        style: TextStyle(color: Colors.red, fontSize: 12),
                                      ),
                                    )
                                  : state.statesActivityData != null
                                      ? _buildPieChart(state.statesActivityData!)
                                      : Center(child: Text('No data available')),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActivityRows(StatesActivityModel statesActivityData) {
    // Filter out Modbus Write and Notifications fields
    final filteredData = statesActivityData.chartData.where((ChartData item) => 
      item.label != 'Modbus Write' && item.label != 'Notifications'
    ).toList();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: filteredData.map((ChartData item) {
        return _alertRow(
          label: item.label,
          count: item.value,
          dotColor: item.colorValue,
        );
      }).toList(),
    );
  }

  Widget _buildPieChart(StatesActivityModel statesActivityData) {
    // Filter out Modbus Write, Notifications, and items with 0 values for better pie chart display
    final filteredData = statesActivityData.chartData.where((ChartData item) => 
      item.value > 0 && item.label != 'Modbus Write' && item.label != 'Notifications'
    ).toList();
    
    // If all values are 0, show a message instead of empty pie chart
    if (filteredData.isEmpty) {
      return Center(
        child: Text(
          'No activity data',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
      );
    }
    
    return PieChart(
      PieChartData(
        sectionsSpace: 2,
        centerSpaceRadius: 30, // Reduced from 40
        sections: filteredData.map((ChartData item) {
          return PieChartSectionData(
            value: item.percentage.toDouble(),
            color: item.colorValue,
            title: '${item.percentage}%',
            radius: 60, // Reduced from 80
            titleStyle: titleStyle,
          );
        }).toList(),
      ),
    );
  }

  TextStyle get titleStyle => TextStyle(
        fontSize: 16, // Reduced from 18
        fontWeight: FontWeight.w700,
        color: Colors.white,
      );

  Widget _alertRow({
    required String label,
    required Color dotColor,
    required int count,
  }) {
    return Container(
      margin: EdgeInsets.all(3), // Reduced from 5
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8), // Reduced padding
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffEAEAEA)),
        borderRadius: BorderRadius.circular(8), // Reduced from 10
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          StatusIndicator(
              textStyle: TextStyle(
                fontSize: 12, // Reduced from 13
                color: Color(0xff4A4A68),
                fontWeight: FontWeight.w600,
              ),
              label: label,
              dotColor: dotColor,
              bgColor: Colors.transparent),
          Gap(8), // Reduced from 10
          Text(
            "$count",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              fontSize: 11, // Reduced from 12
            ),
          ),
        ],
      ),
    );
  }
}