import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:flutter/material.dart';

class AlertsSummary extends StatelessWidget {
  const AlertsSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                StringKeys.alertsSummaryText,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xff4A4A68),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildGradientProgressBar(gradient, value / 100),
              ),
              const SizedBox(width: 10),
              Text(
                value.toInt().toString(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(
                      0xFFFF9A56), // Using orange color similar to the image
                ),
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
