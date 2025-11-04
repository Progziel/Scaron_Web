import 'package:flutter/material.dart';

import '../../styles/app_images.dart';
import '../../translation/string_keys.dart';

class NoDataFlowDiagram extends StatelessWidget {
  const NoDataFlowDiagram({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImages.noDeviceImg),
            SizedBox(height: 16),
            Text(
              StringKeys.noDevicesFound,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
  }
}
