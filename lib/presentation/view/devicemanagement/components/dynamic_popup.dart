
import 'package:flutter/material.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_button.dart';

import '../../../../core/utils/app_logger_util.dart';

class DynamicPopup extends StatelessWidget {
  final String title;
  final String buttonText;
  final VoidCallback onButtonPressed;
  final String? imageAsset;
  final Map<String, String> details;
  final bool showTwoButtons;
  final String? secondButtonText;
  final Color? secondButtonBgColor;
  final Color? secondButtonTextColor;
  final Color? secondButtonBorderColor;
  final VoidCallback? onSecondButtonPressed;
  final VoidCallback? onClose;

  // Header button properties
  final bool showHeaderButton;
  final String? headerButtonText;
  final VoidCallback? onHeaderButtonPressed;
  final Color? headerButtonColor;
  final Color? headerButtonTextColor;
  final Color? headerButtonBorderColor;

  const DynamicPopup({
    super.key,
    required this.title,
    required this.buttonText,
    required this.onButtonPressed,
    required this.details,
    this.showTwoButtons = false,
    this.secondButtonText,
    this.onSecondButtonPressed,
    this.secondButtonBorderColor,
    this.secondButtonBgColor,
    this.secondButtonTextColor,
    this.imageAsset,
    // Header button parameters
    this.showHeaderButton = false,
    this.headerButtonText,
    this.onHeaderButtonPressed,
    this.headerButtonColor,
    this.headerButtonTextColor,
    this.headerButtonBorderColor,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(20),
      child: SizedBox(
        width: 500,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
             Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(bottom:8.0),
                child: GestureDetector(
                onTap: onClose,
                child: Icon(Icons.cancel,color: AppColors.grey,size: 32,)),
              ),
             ),
             
              if (showHeaderButton) _buildHeader(),
        
              // Image
              if (imageAsset != null)
                Padding(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    top: showHeaderButton ? 8 : 0,
                  ),
                  child: Image.asset(
                    imageAsset!,
                    height: 80,
                    width: 80,
                    fit: BoxFit.contain,
                  ),
                ),
        
              // Title
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
        
              // Details container
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.white,
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  children: details.entries.map((entry) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: entry.key == details.keys.last
                                ? Colors.transparent
                                : Colors.grey.shade300,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            entry.key,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                          Flexible(
                            child: Text(
                              entry.value,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
        
              // Bottom buttons
              Row(
                spacing: 5,
                children: [
                  if (showTwoButtons)
                    Expanded(
                      child: EliosButton(
                        title: secondButtonText ?? "",
                        backgroundColor: secondButtonBgColor ?? AppColors.primary,
                        textColor: secondButtonTextColor ?? Colors.white,
                        borderColor: secondButtonBorderColor ?? AppColors.primary,
                        onTap: onSecondButtonPressed ?? () {},
                      ),
                    ),
                  Expanded(
                    child: EliosButton(
                      title: buttonText,
                      backgroundColor: AppColors.primary,
                      onTap: onButtonPressed,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: onHeaderButtonPressed,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: headerButtonColor ?? Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: headerButtonBorderColor ?? Colors.grey.shade300,
                  width: 1,
                ),
              ),
              child: Text(
                headerButtonText ?? "Configuration Device",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: headerButtonTextColor ?? Colors.black87,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Usage example for your specific case
class DeviceSuccessPopup extends StatelessWidget {
  final bool showConfigButton;
  final VoidCallback? onConfigPressed;
  final VoidCallback onViewPressed;

  const DeviceSuccessPopup({
    super.key,
    this.showConfigButton = false,
    this.onConfigPressed,
    required this.onViewPressed,
  });

  @override
  Widget build(BuildContext context) {
    return DynamicPopup(
      title: "Device added successfully",
      buttonText: "View",
      onButtonPressed: onViewPressed,
      imageAsset: "assets/images/success_icon.png", // Your success icon
      details: const {
        "Device Type": "Inverter",
        "SN": "2056201243212001",
        "Plant:": "Maple Solar Farm",
        "User name:": "John alex",
      },
      // Header button configuration
      showHeaderButton: showConfigButton,
      headerButtonText: "Configuration Device",
      onHeaderButtonPressed: onConfigPressed,
      headerButtonColor: Colors.grey.shade100,
      headerButtonTextColor: Colors.black87,
      headerButtonBorderColor: Colors.grey.shade300,
    );
  }
}

// Example usage in your app
class ExampleUsage extends StatefulWidget {
  @override
  State<ExampleUsage> createState() => _ExampleUsageState();
}

class _ExampleUsageState extends State<ExampleUsage> {
  bool enableConfigButton = true; // This controls whether to show the button

  void _showDevicePopup() {
    showDialog(
      context: context,
      builder: (context) => DeviceSuccessPopup(
        showConfigButton: enableConfigButton, // Pass your condition here
        onConfigPressed: () {
          Navigator.pop(context);
          // Handle configuration device action
           AppLogger.info("Configuration Device pressed");
          // Navigate to configuration screen or show another dialog
        },
        onViewPressed: () {
          Navigator.pop(context);
          // Handle view action
           AppLogger.info("View pressed");
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _showDevicePopup,
              child: Text("Show Popup"),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Enable Config Button: "),
                Switch(
                  value: enableConfigButton,
                  onChanged: (value) {
                    setState(() {
                      enableConfigButton = value;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}