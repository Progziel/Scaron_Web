  import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/presentation/logic/listing/device_management_cubit.dart'
    show DeviceManagementCubit;
import 'package:elios_app/presentation/logic/listing/device_management_state.dart';

import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceActionButtons extends StatelessWidget {
  const DeviceActionButtons({super.key});

  // Helper method to get total steps based on device type
  int _getTotalSteps(String? deviceType) {
    if (deviceType?.toLowerCase() == 'inverter') {
      return 6; 
    } else {
      return 3; 
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceManagementCubit, DeviceManagementState>(
      builder: (context, state) {
        final int totalSteps = _getTotalSteps(state.deviceType);
        final int currentStep = state.selectedTabIndex;
        final bool isLastStep = currentStep >= (totalSteps - 1);

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: Colors.grey[200]!),
            ),
          ),
          child: Row(
            children: [
               CustomButton(
                width: 160,
                height: 50,
                title: isLastStep ? 'Register' : 'Next',
                backgroundColor: AppColors.primary,
                borderRadius: 10,
                isLoading: state.isSaving,
                trailing: !isLastStep && !state.isSaving 
                    ? const Icon(
                        Icons.arrow_forward,
                        size: 16,
                        color: Colors.white,
                      )
                    : null,
                onTap: state.isSaving
                    ? null
                    : () {
                        if (isLastStep) {
                          context
                              .read<DeviceManagementCubit>()
                              .saveConfiguration();
                        } else {
                          context
                              .read<DeviceManagementCubit>()
                              .selectTab(currentStep + 1);
                        }
                      },
              ),
            ],
          ),
        );
      },
    );
  }
}