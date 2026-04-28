import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';

import '../../../navigation/app_navigation.dart';
import '../../../navigation/route_name.dart';
import '../../styles/app_images.dart';

class CustomSucessDialog extends StatelessWidget {
  final String? plantName;
  final String? plantType;
  final String? plantOwner;
  final String? capacity;
  final String? plantId;
  final String? deviceName;
  final String? deviceType;
  final String? serialNumber;
  final String? status;
  final String? location;

  const CustomSucessDialog({
    super.key,
    this.plantName,
    this.plantType,
    this.plantOwner,
    this.capacity,
    this.plantId,
    this.deviceName,
    this.deviceType,
    this.serialNumber,
    this.status,
    this.location,
  });

  @override
  Widget build(BuildContext context) {
    final isPlantSuccess = plantName != null &&
        plantType != null &&
        plantOwner != null &&
        capacity != null;
    final isDeviceSuccess = deviceName != null &&
        deviceType != null &&
        serialNumber != null &&
        status != null &&
        location != null;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(20)),
        width: 500,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close, color: Colors.grey),
                ),
              ],
            ),
            Image.asset(AppImages.success),
            const SizedBox(height: 16),
            Text(
              isPlantSuccess
                  ? StringKeys.platnsuccesText
                  : StringKeys.devicensuccesText,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isPlantSuccess
                  ? StringKeys.plantsucesscontext
                  : StringKeys.devicesucesscontext,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isPlantSuccess
                        ? StringKeys.plantDetails
                        : StringKeys.deviceDetails,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (isPlantSuccess) ...[
                    _buildDetailRow(StringKeys.plantNameText, plantName!),
                    const Divider(color: Colors.grey),
                    _buildDetailRow(StringKeys.plantType, plantType!),
                    const Divider(color: Colors.grey),
                    _buildDetailRow(StringKeys.plantownerText, plantOwner!),
                    const Divider(color: Colors.grey),
                    _buildDetailRow(StringKeys.plantownerText, capacity!),
                  ],
                  if (isDeviceSuccess) ...[
                    _buildDetailRow(StringKeys.deviceNameText, deviceName!),
                    const Divider(color: Colors.grey),
                    _buildDetailRow(StringKeys.deviceTypeText, deviceType!),
                    const Divider(color: Colors.grey),
                    _buildDetailRow(StringKeys.serielnumber, serialNumber!),
                    const Divider(color: Colors.grey),
                    _buildDetailRow(StringKeys.statusText, status!),
                    const Divider(color: Colors.grey),
                    _buildDetailRow(StringKeys.locationText, location!),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  AppNavigation.pop();
                  if (isPlantSuccess) {
                    AppNavigation.goNamed(
                      RouteName.plantDetail,
                      pathParameters: {
                        'plantId': plantId ?? '',
                      },
                      queryParameters: {
                        'plantName': plantName ?? '',
                      },
                    );
                  } else if (isDeviceSuccess) {
                    AppNavigation.pushNamed(
                        RouteName.dashboard); // Adjust route if different
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  isPlantSuccess
                      ? StringKeys.viewPlantText
                      : StringKeys.viewDeviceText,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

void showPlantSuccessDialog(
  BuildContext context, {
  required String plantName,
  required String plantType,
  required String plantOwner,
  required String capacity,
  required String plantId,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => CustomSucessDialog(
      plantName: plantName,
      plantType: plantType,
      plantOwner: plantOwner,
      capacity: capacity,
      plantId: plantId,
    ),
  );
}

void showDeviceSuccessDialog(
  BuildContext context, {
  required String deviceName,
  required String deviceType,
  required String serialNumber,
  required String status,
  required String location,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => CustomSucessDialog(
      deviceName: deviceName,
      deviceType: deviceType,
      serialNumber: serialNumber,
      status: status,
      location: location,
    ),
  );
}
