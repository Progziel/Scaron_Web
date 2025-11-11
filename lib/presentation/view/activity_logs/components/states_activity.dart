import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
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
        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                StringKeys.statesActivityText,
                style: AppStyles.subHeading()
              ),
              SizedBox(height: 12), // Reduced from 16
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: state.isLoading
                          ? Center(
                              child: AppIndicator()
                            )
                          : state.statesActivityData != null
                                  ? _buildActivityRows(state.statesActivityData!)
                                  : Center(
                                      child: NoDataWidget(showRefresh: false,
                                      )
                                    ),
                    ),
                    Gap(8), // Reduced from 10
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return SizedBox(
                            height: constraints.maxHeight,
                            child: state.isLoading
                                ? Center(child: AppIndicator())
                                : state.statesActivityData != null
                                    ? _buildPieChart(state.statesActivityData!, constraints)
                                    : const Center(
                                        child: NoDataWidget(showRefresh: false),
                                      ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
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

  Widget _buildPieChart(StatesActivityModel statesActivityData, BoxConstraints constraints) {
    // Filter out Modbus Write, Notifications, and items with 0 values for better pie chart display
    final filteredData = statesActivityData.chartData.where((ChartData item) => 
      item.value > 0 && item.label != 'Modbus Write' && item.label != 'Notifications'
    ).toList();
    
    // If all values are 0, show a message instead of empty pie chart
    if (filteredData.isEmpty) {
      return Center(
        child: Text(
          'No activity data',
          style: AppStyles.body()
        ),
      );
    }
    
    final size = constraints.biggest;
    final radius = (size.shortestSide / 2.4).clamp(36.0, 70.0);
    final centerRadius = radius * 0.55;

    return PieChart(
      PieChartData(
        sectionsSpace: 2,
        centerSpaceRadius: centerRadius,
        sections: filteredData.map((ChartData item) {
          final label = '${item.percentage}%';
          return PieChartSectionData(
            value: item.percentage.toDouble(),
            color: item.colorValue,
            title: label,
            radius: radius,
            titlePositionPercentageOffset: 0.6,
            titleStyle: titleStyle,
          );
        }).toList(),
      ),
    );
  }

  TextStyle get titleStyle => TextStyle(
        fontSize: 12,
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
          Expanded(
            child: StatusIndicator(
                textStyle: AppStyles.body(),
                label: label,
                dotColor: dotColor,
                bgColor: Colors.transparent),
          ),
          const Gap(8),
          Text(
            "$count",
            style:  AppStyles.subHeading2(
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}