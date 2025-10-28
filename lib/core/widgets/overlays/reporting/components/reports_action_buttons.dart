import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class ReportsActionButtons extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onApply;
  final String cancelText;
  final String applyText;

  const ReportsActionButtons({
    super.key,
    required this.onCancel,
    required this.onApply,
    this.cancelText = 'Cancel',
    this.applyText = 'Apply',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomButton(
            onTap: () {
              onCancel;
            },
            width: 150,
            height: 50,
            title: "Back",
            textColor: AppColors.black,
            borderColor: AppColors.grey,
            backgroundColor: AppColors.white,
            borderRadius: 10,
          ),
          const SizedBox(width: 16),
          CustomButton(
            width: 150,
            height: 50,
            title: "OK",
            backgroundColor: AppColors.primary,
            borderRadius: 10,
            onTap: () {
              onApply;
            },
          ),
        ],
      ),
    );
  }
}
