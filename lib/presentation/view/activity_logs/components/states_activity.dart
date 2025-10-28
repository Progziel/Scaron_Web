import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/status_indicator.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:gap/gap.dart';

class StatesActivityChart extends StatelessWidget {
  const StatesActivityChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  StringKeys.statesActivityText,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _alertRow(
                      label: StringKeys.totalUserActions,
                      count: 489,
                      dotColor: Color(0xff4C78FF),
                    ),
                    _alertRow(
                      label: StringKeys.devicesAdded,
                      count: 25,
                      dotColor: AppColors.primary,
                    ),
                    _alertRow(
                      label: StringKeys.configChanges,
                      count: 29,
                      dotColor: Color(0xffFD4895),
                    ),
                    _alertRow(
                      label: StringKeys.firmwareUpdated,
                      count: 5,
                      dotColor: Color(0xff16DBCC),
                    ),
                  ],
                ),
              ],
            ),
            Gap(10),
            Expanded(
              child: SizedBox(
                height: 120,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 40,
                    sections: [
                      PieChartSectionData(
                        value: 46,
                        color: Color(0xff16DBCC),
                        title: '46%',
                        radius: 80,
                        titleStyle: titleStyle,
                      ),
                      PieChartSectionData(
                        value: 29,
                        color: Color(0xffFD4895),
                        title: '29%',
                        radius: 80,
                        titleStyle: titleStyle,
                      ),
                      PieChartSectionData(
                        value: 20,
                        color: AppColors.primary,
                        title: '20%',
                        radius: 80,
                        titleStyle: titleStyle,
                      ),
                      PieChartSectionData(
                        value: 9,
                        color: Color(0xff4C78FF),
                        title: '9%',
                        titleStyle: titleStyle,
                        radius: 80,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle get titleStyle => TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      );

  Widget _alertRow({
    required String label,
    required Color dotColor,
    required int count,
  }) {
    return Container(
      margin: EdgeInsets.all(5),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffEAEAEA)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          StatusIndicator(
              textStyle: TextStyle(
                fontSize: 13,
                color: Color(0xff4A4A68),
                fontWeight: FontWeight.w600,
              ),
              label: label,
              dotColor: dotColor,
              bgColor: Colors.transparent),
          Gap(10),
          Text(
            "$count",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
