import 'package:elios_app/core/styles/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';

class UserOverviewStatusChip extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  const UserOverviewStatusChip({super.key, required this.label, required this.count, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: selected ? AppColors.primary : const Color(0xFFE6E6E6)),
        ),
        child: Row(children: [
          Text(label,
              style: AppStyles.body()
                  
                  ),
          const SizedBox(width: 6),
          CircleAvatar(
              radius: 15,
              backgroundColor: AppColors.primary,
              child: Text('$count',
                  style: AppStyles.body1(color: AppColors.textWhite))),
        ]),
      ),
    );
  }
}
