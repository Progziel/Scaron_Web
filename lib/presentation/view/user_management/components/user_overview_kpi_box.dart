import 'package:flutter/material.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';

class UserOverviewKpiBox extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final bool selected;
  final VoidCallback? onTap;
  const UserOverviewKpiBox({required this.title, required this.value, required this.color, this.selected = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? AppColors.primary : const Color(0xFFE6E6E6)),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Color(0xFF88879B), fontSize: 12)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20, color: Color(0xFF34305E))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
