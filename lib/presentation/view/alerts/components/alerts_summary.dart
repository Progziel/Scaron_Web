import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_cubit.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AlertsSummary extends StatelessWidget {
  const AlertsSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardAlertCubit, DashboardAlertState>(
      builder: (context, state) {
        final summary = state.alertsSummary;
        final inverterCount = summary?.inverter ?? 0;
        final batteryCount = summary?.battery ?? 0;
        final totalCount = summary?.total ?? 0;

        // Calculate progress as percentage (0-100) for progress bar
        // If total is 0, show 0% progress
        final inverterProgress = totalCount > 0
            ? (inverterCount / totalCount * 100).clamp(0.0, 100.0)
            : 0.0;
        final batteryProgress = totalCount > 0
            ? (batteryCount / totalCount * 100).clamp(0.0, 100.0)
            : 0.0;

        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(StringKeys.alertsSummaryText,
                      style: AppStyles.subHeading()),
                  Spacer(),
                  SizedBox(
                    height: 56,
                    child:
                        BlocBuilder<DashboardAlertCubit, DashboardAlertState>(
                      builder: (context, state) {
                        final cubit = context.read<DashboardAlertCubit>();
                        // Map display text to period values
                        String getPeriodValue(String displayText) {
                          if (displayText == StringKeys.dailyText)
                            return StringKeys.dailyText;
                          if (displayText == StringKeys.monthlyText)
                            return StringKeys.monthlyText;
                          if (displayText == StringKeys.yearlyText)
                            return StringKeys.yearlyText;
                          return StringKeys.dailyText;
                        }

                        String getDisplayText(String period) {
                          if (period == StringKeys.dailyText)
                            return StringKeys.dailyText;
                          if (period == StringKeys.monthlyText)
                            return StringKeys.monthlyText;
                          if (period == StringKeys.yearlyText)
                            return StringKeys.yearlyText;
                          return StringKeys.dailyText;
                        }

                        return EliosDropdown<String>(
                          width: 200,
                          items: [
                            StringKeys.dailyText,
                            StringKeys.monthlyText,
                            StringKeys.yearlyText,
                          ],
                          selectedItem: getDisplayText(state.period),
                          onItemSelected: (item) {
                            if (item != null) {
                              final periodValue = getPeriodValue(item);
                              cubit.updatePeriod(periodValue);
                            }
                          },
                          getLabel: (label) => label,
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
              ),
              const SizedBox(height: 16),
              if (state.isLoadingSummary)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: CircularProgressIndicator(),
                  ),
                )
              else ...[
                _buildAlertItem(
                  StringKeys.inverterAlertsText,
                  const LinearGradient(
                    colors: [Color(0xFFFF9A56), Color(0xFFFF6B6B)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  inverterCount.toDouble(),
                  inverterProgress,
                ),
                _buildAlertItem(
                  StringKeys.batteryAlertsText,
                  const LinearGradient(
                    colors: [Color(0xFF9C88FF), Color(0xFF6C5CE7)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  batteryCount.toDouble(),
                  batteryProgress,
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildAlertItem(
      String title, LinearGradient gradient, double value, double progress) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppStyles.body()),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildGradientProgressBar(
                    gradient, progress.clamp(0.0, 100.0) / 100),
              ),
              const SizedBox(width: 20),
              Text(value.toInt().toString(),
                  style: AppStyles.subHeading(color: AppColors.textPrimary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGradientProgressBar(LinearGradient gradient, double progress) {
    return Container(
      height: 18,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Background
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            // Progress bar with gradient
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
