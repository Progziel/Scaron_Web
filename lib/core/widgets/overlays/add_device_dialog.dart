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
import 'package:elios_app/presentation/logic/listing/device_management/device_list_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_device/plant_device_cubit.dart';

class AddDeviceDialog extends StatelessWidget {
  final BuildContext? parentContext;
  final String? preselectedPlantId;
  const AddDeviceDialog(
      {super.key, this.parentContext, this.preselectedPlantId});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AddDeviceCubit()),
        BlocProvider(create: (context) => PlantListCubit()),
      ],
      child: _AddDeviceDialogContent(
        parentContext: parentContext,
        preselectedPlantId: preselectedPlantId,
      ),
    );
  }
}

class _AddDeviceDialogContent extends StatefulWidget {
  final BuildContext? parentContext;
  final String? preselectedPlantId;
  const _AddDeviceDialogContent({this.parentContext, this.preselectedPlantId});
  @override
  State<_AddDeviceDialogContent> createState() =>
      _AddDeviceDialogContentState();
}

class _AddDeviceDialogContentState extends State<_AddDeviceDialogContent> {
  final List<String> deviceTypes = ['INVERTER', 'BATTERY'];
  late final TextEditingController _plantNameController;
  @override
  void initState() {
    super.initState();
    _plantNameController = TextEditingController();
    // Clear DSN controller to ensure it's empty when dialog opens
    final cubit = context.read<AddDeviceCubit>();
    cubit.dsnController.clear();
    cubit.updateDSN('');
    // Load plants when dialog opens
    cubit.loadPlants(context);
  }

  @override
  void dispose() {
    _plantNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PlantListCubit, PlantListState>(
      // Listen for when plants are loaded
      listenWhen: (previous, current) =>
          previous.isLoading && !current.isLoading && current.plants.isNotEmpty,
      listener: (context, plantState) {
        // Auto-select the preselected plant when plants are loaded
        if (widget.preselectedPlantId != null &&
            widget.preselectedPlantId!.isNotEmpty &&
            plantState.plants.isNotEmpty) {
          final plantExists = plantState.plants.any(
            (plant) => plant.id == widget.preselectedPlantId,
          );
          if (plantExists) {
            final cubit = context.read<AddDeviceCubit>();
            // Only set if not already selected
            if (cubit.state.selectedUser != widget.preselectedPlantId) {
              cubit.updateSelectedUser(widget.preselectedPlantId!);
            }
            // Ensure DSN controller is cleared when plant is preselected
            cubit.dsnController.clear();
            cubit.updateDSN('');
          }
        }
      },
      child: BlocListener<AddDeviceCubit, AddDeviceState>(
        listenWhen: (previous, current) =>
            previous.isLoading &&
            !current.isLoading &&
            current.errorMessage == null,
        listener: (context, state) {
          // Device added successfully - refresh device lists
          final parentCtx = widget.parentContext;
          if (parentCtx != null) {
            // Refresh DeviceListCubit (for device management page)
            try {
              final deviceListCubit = parentCtx.read<DeviceListCubit>();
              deviceListCubit.refresh();
            } catch (e) {
              // DeviceListCubit not available in parent context
            }
            // Refresh PlantDeviceCubit (for plant detail page)
            try {
              final plantDeviceCubit = parentCtx.read<PlantDeviceCubit>();
              // Reload devices by calling updateSelectedTab with current tab index
              final currentTabIndex = plantDeviceCubit.state.selectedTabIndex;
              plantDeviceCubit.updateSelectedTab(currentTabIndex);
            } catch (e) {
              // PlantDeviceCubit not available in parent context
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
                            key: const ValueKey('serial_number_field'),
                            labelText: StringKeys.sntext,
                            hintText: 'Enter serial number',
                            controller: cubit.serialNumberController,
                            onChanged: (value) {
                              cubit.updateSerialNumber(value);
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Serial number is required';
                              }
                              return null;
                            },
                          ),
                          // DSN Input - Only show for INVERTER device type
                          if (addDeviceState.deviceType == 'INVERTER') ...[
                            const SizedBox(height: 16),
                            EliosWidgetTextField(
                              key: const ValueKey('dsn_field'),
                              labelText: 'DSN',
                              hintText: 'Enter DSN',
                              controller: cubit.dsnController,
                              onChanged: (value) {
                                cubit.updateDSN(value);
                              },
                              validator: (value) {
                                if (addDeviceState.deviceType == 'INVERTER') {
                                  if (value == null || value.isEmpty) {
                                    return 'DSN is required for INVERTER';
                                  }
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                          ],
                          // Plant Selection
                          // const Text(
                          //   StringKeys.plantName,
                          //   style: TextStyle(
                          //       fontSize: 14, fontWeight: FontWeight.w500),
                          // ),
                          const SizedBox(height: 8),
                          _buildPlantSelector(context, plantState),
                          const SizedBox(height: 24),
                          // Save Button
                          SizedBox(
                            width: double.infinity,
                            child: EliosButton(
                              onTap: addDeviceState.isLoading
                                  ? null
                                  : () =>
                                      _onSaveDevice(context, addDeviceState),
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
      ),
    );
  }

  Widget _buildPlantSelector(BuildContext context, PlantListState plantState) {
    final cubit = context.read<AddDeviceCubit>();

    // If preselectedPlantId is provided, show read-only text field instead of dropdown
    if (widget.preselectedPlantId != null &&
        widget.preselectedPlantId!.isNotEmpty) {
      // Find the plant name from the loaded plants
      if (plantState.plants.isNotEmpty) {
        final selectedPlant = plantState.plants.firstWhere(
          (plant) => plant.id == widget.preselectedPlantId,
          orElse: () => plantState.plants.first,
        );
        final plantName = selectedPlant.name ?? 'Unnamed Plant';
        // Update controller text if it's different
        if (_plantNameController.text != plantName) {
          _plantNameController.text = plantName;

          // Ensure DSN controller remains empty and is not affected
          // Use post frame callback to ensure this happens after the build
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && cubit.dsnController.text.isNotEmpty) {
              cubit.dsnController.clear();
              cubit.updateDSN('');
            }
          });
        }
      }
      return EliosWidgetTextField(
        key: const ValueKey('plant_name_field'),
        labelText: StringKeys.plantName,
        hintText: StringKeys.plantName,
        controller: _plantNameController,
        readOnly: true,
        onChanged: (value) {},
      );
    }
    // Show dropdown if no preselected plant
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

    // Validate DSN for INVERTER device type
    if (state.deviceType == 'INVERTER' && state.dsn.isEmpty) {
      showCustomSnackbar(
        context: context,
        message: 'DSN is required for INVERTER device type',
        type: SnackbarType.error,
      );
      return;
    }

    // Call the cubit method to add device
    context.read<AddDeviceCubit>().onAddDevice(
          context,
          state.sn,
          state.deviceType,
          state.selectedUser,
        );
    // Success is handled by BlocListener above
  }
}

Future<bool?> showAddDeviceDialog(BuildContext context,
    {String? preselectedPlantId, BuildContext? parentContext}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) => AddDeviceDialog(
      parentContext: parentContext ??
          context, // Use provided parentContext or fallback to context
      preselectedPlantId: preselectedPlantId,
    ),
  );
}
