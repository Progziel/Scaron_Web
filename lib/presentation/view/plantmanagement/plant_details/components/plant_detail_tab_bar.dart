import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/overlays/add_device_dialog.dart';
import 'package:flutter/material.dart';
import '../../../../../core/styles/theme/app_color.dart';
import '../../../../../core/widgets/elios_tab_bar.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';

class PlantDetailTabBar extends StatelessWidget {
  const PlantDetailTabBar({super.key, required this.tabController, this.plantId});
  final TabController tabController;
  final String? plantId;

  @override
  Widget build(BuildContext context) {
    // ✅ CHECK PERMISSION FROM LOCALSTORAGE
    final user = localStorage.getUser();
    final bool allowDeviceCreation = (user?.allowDeviceCreation ?? false) && 
                                     (user?.role != UserRole.endUser);
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          EliosTabBar(
            tabController: tabController,
            tabs: ["Overview", "Info", "Devices", "Alerts"],
          ),
          Spacer(),
          // ✅ SHOW BUTTON ONLY IF allowDeviceCreation IS TRUE AND ROLE IS NOT END USER
          if (allowDeviceCreation)
            CustomButton(
              title: "Add Device",
              backgroundColor: AppColors.primary,
              borderRadius: 10,
              onTap: () {
                showAddDeviceDialog(context, preselectedPlantId: plantId);
              },
            ),
        ],
      ),
    );
  }
}

// Function to show Add Device Dialog (from previous code)
void showAddDeviceDialog(BuildContext context, {String? preselectedPlantId}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) => AddDeviceDialog(
      parentContext: context, // Pass parent context for refreshing lists
      preselectedPlantId: preselectedPlantId,
    ),
  );
}
