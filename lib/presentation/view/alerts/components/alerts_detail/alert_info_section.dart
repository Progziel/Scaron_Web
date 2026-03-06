import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/overlays/add_device_dialog.dart';
import 'package:elios_app/presentation/view/alerts/components/alerts_detail/alert_info_table.dart'
    show AlertInfoTable;
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../../core/styles/theme/app_color.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/elios_container_layout.dart';
import 'package:elios_app/initializer.dart';

class AlertInfoSection extends StatelessWidget {
  const AlertInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ CHECK PERMISSION FROM LOCALSTORAGE
    final bool allowDeviceCreation = localStorage.getUser()?.allowDeviceCreation ?? false;
    
    return EliosContainerLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                StringKeys.alertInfoText,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff4A4A68),
                ),
              ),
              Spacer(),
              // ✅ SHOW BUTTON ONLY IF allowDeviceCreation IS TRUE
              if (allowDeviceCreation)
                CustomButton(
                  onTap: () {
                    showAddDeviceDialog(context);
                    // AppNavigation.pushNamed(RouteName.devicemanagement);
                  },
                  borderRadius: 10,
                  title: StringKeys.remoteSetting,
                  backgroundColor: AppColors.primary,
                ),
            ],
          ),
          const Divider(color: Colors.grey, thickness: 0.5),
          const Gap(16),
          Expanded(child: const AlertInfoTable()),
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
    builder: (BuildContext dialogContext) => AddDeviceDialog(
      parentContext: context, // Pass parent context for refreshing lists
    ),
  );

  
}
