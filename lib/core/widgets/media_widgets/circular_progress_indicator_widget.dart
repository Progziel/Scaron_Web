import 'package:flutter/material.dart';

import '../../styles/app_styles.dart';
import '../../styles/theme/app_color.dart';

class CircularProgressIndicatorWidget extends StatelessWidget {
  final bool isLoading;
  final String progress;

  const CircularProgressIndicatorWidget({
    super.key,
    required this.isLoading,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      final percent = double.tryParse(progress) ?? 0;
      return Container(
        height: 125,
        width: 125,
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.7),
          shape: BoxShape.circle,
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                '${percent.toStringAsFixed(0)} %',
                style: AppStyles.body2(),
              ),
            ),
            SizedBox(
              height: 125,
              width: 125,
              child: CircularProgressIndicator(
                strokeWidth: 5,
                strokeCap: StrokeCap.round,
                value: percent / 100,
                backgroundColor: Colors.grey[300],
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
          ],
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

