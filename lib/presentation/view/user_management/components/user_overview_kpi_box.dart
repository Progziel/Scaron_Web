import 'package:elios_app/core/styles/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';

class UserOverviewKpiBox extends StatelessWidget {
  final String title;
  final String value;
  final String icon;
  final Color color;
  final bool selected;
  final double scale;
  final VoidCallback? onTap;
  const UserOverviewKpiBox(
      {super.key,
      required this.title,
      required this.value,
      required this.color,
      this.selected = false,
      this.onTap,
      required this.icon,
      required this.scale});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.themeGrey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value,
                    style: AppStyles.heading(
                        color: selected
                            ? AppColors.textWhite
                            : AppColors.textBlack)),
                const SizedBox(height: 4),
                Text(title,
                    style: AppStyles.subHeading(
                        color: selected
                            ? AppColors.textWhite
                            : AppColors.themeTextDark)),
              ],
            ),
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.white
                    : AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset(
                icon,
                scale: scale,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
