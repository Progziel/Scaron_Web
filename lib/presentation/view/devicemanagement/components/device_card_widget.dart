
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/presentation/view/devicemanagement/device_management_screen.dart';
import 'package:flutter/material.dart';

import '../../../../core/styles/theme/app_color.dart';
class DeviceCard extends StatelessWidget {
  final DeviceType type;
  final String title;
  final String count;
  final String imagePath;
  final Color color;
  final DeviceType selectedDeviceType;
  final VoidCallback onTap;

  const DeviceCard({
    super.key,
    required this.type,
    required this.title,
    required this.count,
    required this.imagePath,
    required this.color,
    required this.selectedDeviceType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedDeviceType == type;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    count,
                    style: AppStyles.heading(
                     
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                  Text(
                    title,
                    style: AppStyles.body(
                 
                      color: isSelected ? Colors.white : Colors.grey[600] ?? AppColors.themeTextDark,
                  
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(
                  imagePath,
                  width: 24,
                  height: 24,
                  color: isSelected ? Colors.white : color,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}