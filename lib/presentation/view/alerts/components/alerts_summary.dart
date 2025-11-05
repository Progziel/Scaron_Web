import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:flutter/material.dart';

class AlertsSummary extends StatelessWidget {
  const AlertsSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return EliosCommonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
               Text(
                StringKeys.alertsSummaryText,
                style: AppStyles.subHeading()
              ),
              Spacer(),
              SizedBox(
                height: 56,
                child: EliosDropdown<String>(
                  width: 200,
                  items: [
                    StringKeys.monthlyText,
                    StringKeys.yearlyText,
                    StringKeys.dailyText
                  ],
                  onItemSelected: (item) {},
                  getLabel: (label) => label,
                ),
              ),
              const SizedBox(width: 16),
            ],
          ),
          const SizedBox(height: 16),
          _buildAlertItem(
             StringKeys.inverterAlertsText,
              const LinearGradient(
                colors: [Color(0xFFFF9A56), Color(0xFFFF6B6B)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              65),
          _buildAlertItem(
               StringKeys.batteryAlertsText,
              const LinearGradient(
                colors: [Color(0xFF9C88FF), Color(0xFF6C5CE7)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              32),
          _buildAlertItem(
              StringKeys.generatorAlertsText,
              const LinearGradient(
                colors: [Color(0xFF74B9FF), Color(0xFF0984E3)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              22),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildAlertItem(String title, LinearGradient gradient, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppStyles.body()
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildGradientProgressBar(gradient, value / 100),
              ),
              const SizedBox(width: 20),
              Text(
                value.toInt().toString(),
                style: AppStyles.subHeading(color: AppColors.textPrimary)
              ),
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
