import 'package:elios_app/presentation/view/devicemanagement/components/devicel_ist.dart';

import 'package:flutter/material.dart';


class Devicestatuschip extends StatelessWidget {
  final String title;
  final int count;
  final DevicelistStatus status; // The status this chip represents
  final DevicelistStatus selectedStatus; // The currently selected status
  final Color color;
  final VoidCallback onTap;

  const Devicestatuschip({
    super.key,
    required this.title,
    required this.count,
    required this.status,
    required this.selectedStatus,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedStatus == status;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        width: 120,
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? color : Colors.grey.withOpacity(0.3),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xff4A4A68),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  "$count",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
