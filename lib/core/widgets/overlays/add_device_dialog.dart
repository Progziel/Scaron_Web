import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_state.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/presentation/logic/add_device/add_device_cubit.dart';
import 'package:elios_app/presentation/logic/add_device/add_device_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_button.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/elios_widget_text_field.dart';
import 'package:flutter/services.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_list_cubit.dart';

class AddDeviceDialog extends StatelessWidget {
  final BuildContext? parentContext;
  
  const AddDeviceDialog({super.key, this.parentContext});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AddDeviceCubit()),
        BlocProvider(create: (context) => PlantListCubit()),
      ],
      child: _AddDeviceDialogContent(parentContext: parentContext),
    );
  }
}

class _AddDeviceDialogContent extends StatefulWidget {
  final BuildContext? parentContext;
  
  const _AddDeviceDialogContent({this.parentContext});

  @override
  State<_AddDeviceDialogContent> createState() =>
      _AddDeviceDialogContentState();
}

class _AddDeviceDialogContentState extends State<_AddDeviceDialogContent> {
  final List<String> deviceTypes = [
  'INVERTER',
    'BATTERY'
  ];

  @override
  void initState() {
    super.initState();
    // Load plants when dialog opens
    context.read<AddDeviceCubit>().loadPlants(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddDeviceCubit, AddDeviceState>(
      listenWhen: (previous, current) => 
        previous.isLoading && !current.isLoading && current.errorMessage == null,
      listener: (context, state) {
        // Device added successfully - refresh device list
        final parentCtx = widget.parentContext;
        if (parentCtx != null) {
          try {
            final deviceListCubit = parentCtx.read<DeviceListCubit>();
            deviceListCubit.refresh();
          } catch (e) {
            // DeviceListCubit not available in parent context
          }
        }
        // Close dialog after successful addition
        Navigator.of(context).pop(true);
      },
      child: BlocBuilder<AddDeviceCubit, AddDeviceState>(
        builder: (context, addDeviceState) {
          return BlocBuilder<PlantListCubit, PlantListState>(
            builder: (context, plantState) {
              final cubit = context.read<AddDeviceCubit>();
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: Container(
                width: 500,
                constraints: const BoxConstraints(maxHeight: 600),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.white,
                ),
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            StringKeys.adddeviceText,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const Text(
                        StringKeys.registerNewDeviceText,
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 24),

                      // Device Type Selection
                      const Text(
                        StringKeys.deviceTypeText,
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 56,
                        child: EliosDropdown<String>(
                          items: deviceTypes,
                          onItemSelected: (value) {
                            if (value != null) {
                              context
                                  .read<AddDeviceCubit>()
                                  .updateDeviceType(value);
                            }
                          },
                          getLabel: (item) => item,
                          hintText: StringKeys.selectText,
                          selectedItem: addDeviceState.deviceType.isEmpty
                              ? null
                              : addDeviceState.deviceType,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Serial Number Input
                         EliosWidgetTextField(
                                    labelText: StringKeys.sntext,
                                    hintText: 'Enter 15 digit serial number',
                                    controller: cubit.serialNumberController,
                                    maxLength: 15,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(15),
                                    ],
                                    onChanged: (value) {
                                      cubit.updateSerialNumber(value);
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Serial number is required';
                                      }

                                      // Check if it's exactly 15 digits
                                      if (value.length != 15) {
                                        return 'Serial number must be exactly 15 digits';
                                      }

                                      // Check if it contains only digits
                                      if (!RegExp(r'^\d{15}$').hasMatch(value)) {
                                        return 'Serial number must contain only digits';
                                      }

                                      return null;
                                    },
                                  ),
                      const SizedBox(height: 16),

                      // Plant Selection
                      const Text(
                        StringKeys.planttext,
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      _buildPlantSelector(context, plantState),
                      const SizedBox(height: 24),

                      // Save Button
                      SizedBox(
                        width: double.infinity,
                        child: EliosButton(
                          onTap: addDeviceState.isLoading
                              ? null
                              : () => _onSaveDevice(context, addDeviceState),
                          title: addDeviceState.isLoading
                              ? 'Adding...'
                              : StringKeys.saveText,
                          backgroundColor: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        StringKeys.devicesupportText,
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
      ),
    );
  }

  Widget _buildPlantSelector(BuildContext context, PlantListState plantState) {
    if (plantState.isLoading && plantState.plants.isEmpty) {
      return Container(
        height: 56,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: AppIndicator(size: 20),
        ),
      );
    }

    if (plantState.plants.isEmpty) {
      return Container(
        height: 56,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Text('No plants available'),
        ),
      );
    }

    return SizedBox(
      height: 56,
      child: EliosDropdown<String>(
        items: plantState.plants.map((plant) => plant.id ?? '').toList(),
        onItemSelected: (value) {
          if (value != null) {
            context.read<AddDeviceCubit>().updateSelectedUser(value);
          }
        },
        getLabel: (item) {
          final plant = plantState.plants.firstWhere(
            (p) => p.id == item,
            orElse: () => plantState.plants.first,
          );
          return plant.name ?? 'Unnamed Plant';
        },
        hintText: StringKeys.selectPlantText,
        selectedItem: context.read<AddDeviceCubit>().state.selectedUser.isEmpty
            ? null
            : context.read<AddDeviceCubit>().state.selectedUser,
      ),
    );
  }


  void _onSaveDevice(BuildContext context, AddDeviceState state) {
    // Validate input
    if (state.sn.isEmpty ||
        state.deviceType.isEmpty ||
        state.selectedUser.isEmpty) {
      String errorMessage = 'Please fill all required fields:';
      if (state.deviceType.isEmpty) {
        errorMessage += ' Device Type,';
      }
      if (state.sn.isEmpty) {
        errorMessage += ' Serial Number,';
      }
      if (state.selectedUser.isEmpty) {
        errorMessage += ' Plant';
      }
      errorMessage = errorMessage.replaceAll(RegExp(r',$'), '');

      showCustomSnackbar(
        context: context,
        message: errorMessage,
        type: SnackbarType.error,
      );
      return;
    }

    // Call the cubit method to add device
    context
        .read<AddDeviceCubit>()
        .onAddDevice(
          context,
          state.sn,
          state.deviceType,
          state.selectedUser,
        );
    // Success is handled by BlocListener above
  }
}

Future<bool?> showAddDeviceDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) => AddDeviceDialog(parentContext: context),
  );
}
