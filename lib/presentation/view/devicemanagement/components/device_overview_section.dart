import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_card_widget.dart' show DeviceCard;
import 'package:elios_app/presentation/view/devicemanagement/device_management_screen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

// Device Overview Section Widget
class DeviceOverviewSection extends StatelessWidget {
  final DeviceType selectedDeviceType;
  final Function(DeviceType) onDeviceSelected;

  const DeviceOverviewSection({
    super.key,
    required this.selectedDeviceType,
    required this.onDeviceSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 24,
                color: Colors.orange,
              ),
              const SizedBox(width: 8),
              const Text(
                StringKeys.deviceOverviewText,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const Gap(20),
          Row(
            children: [
              DeviceCard(
                type: DeviceType.total,
                title: StringKeys.totalDevicesText,
                count: '465',
                imagePath: AppImages.deviceimg,
                color: Colors.orange,
                selectedDeviceType: selectedDeviceType,
                onTap: () => onDeviceSelected(DeviceType.total),
              ),
              const Gap(16),
              DeviceCard(
                type: DeviceType.inverter,
                 title: StringKeys.inverterText,
                count: '365',
                imagePath: AppImages.inverterimg,
                color: Colors.orange,
                selectedDeviceType: selectedDeviceType,
                onTap: () => onDeviceSelected(DeviceType.inverter),
              ),
              const Gap(16),
              DeviceCard(
                type: DeviceType.battery,
              title: StringKeys.batteryText,
                count: '50',
                imagePath: AppImages.batteryimg,
                color: Colors.orange,
                selectedDeviceType: selectedDeviceType,
                onTap: () => onDeviceSelected(DeviceType.battery),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
