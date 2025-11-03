import 'package:flutter/material.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';

class UserOverviewStatusChip extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  const UserOverviewStatusChip({required this.label, required this.count, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : const Color(0xFFE6E6E6)),
        ),
        child: Row(children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4A4A68))),
          const SizedBox(width: 6),
          CircleAvatar(
              radius: 9,
              backgroundColor: AppColors.primary,
              child: Text('$count',
                  style: const TextStyle(color: Colors.white, fontSize: 11))),
        ]),
      ),
    );
  }
}
