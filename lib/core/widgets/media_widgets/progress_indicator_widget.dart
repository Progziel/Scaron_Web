import 'package:flutter/material.dart';

import '../../styles/app_styles.dart';
import '../../styles/theme/app_color.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  final bool isLoading;
  final String progress;

  const ProgressIndicatorWidget({
    super.key,
    required this.isLoading,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      final percent = double.tryParse(progress) ?? 0;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '${percent.toStringAsFixed(0)}% uploaded',
            style: AppStyles.body2(),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: percent / 100,
            minHeight: 6,
            borderRadius: BorderRadius.circular(25),
            backgroundColor: Colors.grey[300],
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        ],
      );
    }
    return const SizedBox.shrink();
  }
}