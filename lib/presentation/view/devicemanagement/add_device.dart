import 'package:elios_app/presentation/logic/add_device/add_device_cubit.dart';
import 'package:elios_app/presentation/logic/add_device/add_device_state.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/elios_widget_text_field.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/elios_button.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/initializer.dart';

class AddDeviceView extends StatelessWidget {
  final String plantId;

  const AddDeviceView({
    super.key,
    this.plantId = '',
  });

  @override
  Widget build(BuildContext context) {
    // ✅ CHECK PERMISSION FROM LOCALSTORAGE
    final bool allowDeviceCreation =
        localStorage.getUser()?.allowDeviceCreation ?? false;

    // If no permission, show error and pop back
    if (!allowDeviceCreation) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showCustomSnackbar(
          context: context,
          message: StringKeys.noPermissionToAddDevice,
          type: SnackbarType.error,
        );
        Navigator.of(context).pop();
      });
      return Scaffold(
        appBar: AppBar(title: Text(StringKeys.addSN)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final bool hasPreselectedPlant = plantId.isNotEmpty;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AddDeviceCubit()),
        BlocProvider(create: (context) => PlantListCubit()),
      ],
      child: Builder(
        builder: (context) {
          final cubit = context.read<AddDeviceCubit>();
          final plantCubit = context.read<PlantListCubit>();

          // Load plants only if no preselected plant
          if (!hasPreselectedPlant) {
            cubit.loadPlants(context);
          } else {
            // Set preselected plantId
            cubit.updateSelectedUser(plantId);
            // Still load plants to get the plant name for display
            plantCubit.refresh();
          }

          return SafeArea(
            child: Scaffold(
              backgroundColor: const Color(0xFFF8F9FA),
              appBar: AppBar(
                title: Text(StringKeys.addSN),
                centerTitle: true,
              ),
              body: BlocBuilder<AddDeviceCubit, AddDeviceState>(
                builder: (context, state) {
                  final List<String> deviceTypes = [
                    StringKeys.inverterText,
                    StringKeys.batteryText
                  ];

                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 20),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        StringKeys.deviceTypeText,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.darkGrey,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      EliosDropdown<String>(
                                        items: deviceTypes,
                                        onItemSelected: (value) {
                                          if (value != null) {
                                            cubit.updateDeviceType(value);
                                          }
                                        },
                                        hintText: StringKeys.selectDeviceType,
                                        getLabel: (item) => item,
                                        selectedItem: state.deviceType.isEmpty
                                            ? null
                                            : state.deviceType,
                                        fillColor: Colors.white,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  EliosWidgetTextField(
                                    labelText: StringKeys.sntext,
                                    hintText:
                                        'Enter serial number (max 20 characters)',
                                    controller: cubit.serialNumberController,
                                    maxLength: 20,

                                    // inputFormatters: [
                                    //   FilteringTextInputFormatter.digitsOnly,
                                    //   LengthLimitingTextInputFormatter(20),
                                    // ],
                                    onChanged: (value) {
                                      cubit.updateSerialNumber(value);
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return StringKeys.snRequired;
                                      }

                                      // Check if it's within max length
                                      if (value.length > 20) {
                                        return 'Serial number must be maximum 20 characters';
                                      }

                                      // Check if it contains only digits
                                      // if (!RegExp(r'^\d{20}$').hasMatch(value)) {
                                      //   return 'Serial number must contain only digits';
                                      // }

                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 20),

                                  // Conditionally show plant selection UI
                                  if (hasPreselectedPlant)
                                    // Show plant info (read-only) when plantId is passed
                                    BlocBuilder<PlantListCubit, PlantListState>(
                                      builder: (context, plantState) {
                                        if (plantState.isLoading &&
                                            plantState.plants.isEmpty) {
                                          return Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                  color: Colors.grey.shade300),
                                            ),
                                            child: Row(
                                              children: [
                                                AppIndicator(size: 25),
                                                const SizedBox(width: 12),
                                                Text(StringKeys
                                                    .loadingPlantsInfo),
                                              ],
                                            ),
                                          );
                                        }

                                        String plantName =
                                            StringKeys.selectPlantText;
                                        if (plantState.plants.isNotEmpty) {
                                          try {
                                            final plant =
                                                plantState.plants.firstWhere(
                                              (p) => p.id == plantId,
                                            );
                                            plantName = plant.name ??
                                                StringKeys.unNamedPlantText;
                                          } catch (e) {
                                            AppLogger.info(
                                                'Plant not found: $plantId');
                                          }
                                        }

                                        return EliosWidgetTextField(
                                          labelText: StringKeys.planttext,
                                          hintText: StringKeys.planttext,
                                          controller: TextEditingController(
                                              text: plantName),
                                          readOnly: true,
                                        );
                                      },
                                    )
                                  else
                                    // Show searchable plant selection with pagination
                                    _buildSearchablePlantSelector(
                                        context, cubit, plantCubit),

                                  const SizedBox(height: 50),
                                  SizedBox(
                                    width: double.infinity,
                                    child: EliosButton(
                                      onTap: state.isLoading
                                          ? null
                                          : () async {
                                              // Validate input
                                              if (state.sn.isEmpty ||
                                                  state.deviceType.isEmpty) {
                                                showCustomSnackbar(
                                                  context: context,
                                                  message:
                                                      StringKeys.snPopupText,
                                                  type: SnackbarType.error,
                                                );
                                                return;
                                              }

                                              // Use plantId from constructor if available, otherwise from state
                                              final finalPlantId =
                                                  hasPreselectedPlant
                                                      ? plantId
                                                      : state.selectedUser;

                                              if (finalPlantId.isEmpty) {
                                                showCustomSnackbar(
                                                  context: context,
                                                  message: StringKeys
                                                      .pleaseSelectPlant,
                                                  type: SnackbarType.error,
                                                );
                                                return;
                                              }

                                              AppLogger.info(
                                                'AddDeviceView adding with sn: ${state.sn}, '
                                                'deviceType: ${state.deviceType}, plantId: $finalPlantId',
                                              );

                                              await cubit.onAddDevice(
                                                context,
                                                state.sn,
                                                state.deviceType,
                                                finalPlantId,
                                              );
                                            },
                                      title: state.isLoading
                                          ? 'Adding...'
                                          : StringKeys.next,
                                      backgroundColor: AppColors.primary,
                                      borderColor: AppColors.lightGrey,
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchablePlantSelector(
    BuildContext context,
    AddDeviceCubit cubit,
    PlantListCubit plantCubit,
  ) {
    return BlocBuilder<PlantListCubit, PlantListState>(
      builder: (context, plantState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Label
            Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 8),
              child: Text(
                'Select Plant',
                style: TextStyle(
                  color: AppColors.darkGrey,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            // Search Field
            EliosWidgetTextField(
              hintText: 'Search plants...',
              prefixIcon: Icon(Icons.search, color: AppColors.darkGrey),
              onChanged: (value) {
                plantCubit.search(value);
              },
              labelText: '',
            ),

            const SizedBox(height: 12),

            // Plant List Container
            Container(
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.lightGrey),
              ),
              child: _buildPlantList(context, plantState, plantCubit, cubit),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPlantList(
    BuildContext context,
    PlantListState plantState,
    PlantListCubit plantCubit,
    AddDeviceCubit cubit,
  ) {
    // Loading state
    if (plantState.isLoading && plantState.plants.isEmpty) {
      return const Center(child: AppIndicator());
    }

    // Error state
    if (plantState.errorMessage != null && plantState.plants.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                plantState.errorMessage!,
                style: TextStyle(color: AppColors.errors),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              EliosButton(
                title: 'Retry',
                onTap: () => plantCubit.refresh(),
              ),
            ],
          ),
        ),
      );
    }

    // Empty state
    if (plantState.plants.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off, size: 48, color: AppColors.darkGrey),
              const SizedBox(height: 8),
              Text(
                'No plants found',
                style: TextStyle(color: AppColors.darkGrey),
              ),
            ],
          ),
        ),
      );
    }

    // Plant list with pagination
    return BlocBuilder<AddDeviceCubit, AddDeviceState>(
      builder: (context, addDeviceState) {
        return RefreshIndicator(
          onRefresh: () async {
            plantCubit.refresh();
          },
          child: ListView.builder(
            controller: plantCubit.scrollController,
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount:
                plantState.plants.length + (plantState.hasReachedMax ? 0 : 1),
            itemBuilder: (context, index) {
              // Loading indicator at the end
              if (index >= plantState.plants.length) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: AppIndicator(size: 24)),
                );
              }

              final plant = plantState.plants[index];
              final isSelected = addDeviceState.selectedUser == plant.id;

              return InkWell(
                onTap: () {
                  cubit.updateSelectedUser(plant.id ?? '');
                  AppLogger.info(
                    'Selected Plant ID: ${plant.id}, Name: ${plant.name}',
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color:
                          isSelected ? AppColors.primary : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Plant icon
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.lightGrey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.solar_power,
                          size: 20,
                          color: isSelected ? Colors.white : AppColors.darkGrey,
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Plant info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              plant.name ?? 'Unnamed Plant',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.black,
                              ),
                            ),
                            if (plant.address != null &&
                                plant.address!.isNotEmpty)
                              Text(
                                plant.address!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.darkGrey,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),

                      // Selected indicator
                      if (isSelected)
                        Icon(
                          Icons.check_circle,
                          color: AppColors.primary,
                          size: 24,
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
