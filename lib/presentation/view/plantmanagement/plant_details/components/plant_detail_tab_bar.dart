import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/overlays/add_device_dialog.dart';
import 'package:flutter/material.dart';
import '../../../../../core/styles/theme/app_color.dart';
import '../../../../../core/widgets/elios_tab_bar.dart';
import 'package:elios_app/initializer.dart';

class PlantDetailTabBar extends StatelessWidget {
  const PlantDetailTabBar({super.key, required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    // ✅ CHECK PERMISSION FROM LOCALSTORAGE
    final bool allowDeviceCreation = localStorage.getUser()?.allowDeviceCreation ?? false;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          EliosTabBar(
            tabController: tabController,
            tabs: ["Overview", "Info", "Devices", "Alerts"],
          ),
          Spacer(),
          // ✅ SHOW BUTTON ONLY IF allowDeviceCreation IS TRUE
          if (allowDeviceCreation)
            CustomButton(
              title: "Add Device",
              backgroundColor: AppColors.primary,
              borderRadius: 10,
              onTap: () {
                showAddDeviceDialog(context);
              },
            ),
        ],
      ),
    );
  }
}

// Function to show Add Device Dialog (from previous code)
void showAddDeviceDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => const AddDeviceDialog(),
  );
}
