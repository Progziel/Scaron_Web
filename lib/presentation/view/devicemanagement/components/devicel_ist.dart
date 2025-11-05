import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/overlays/add_device_dialog.dart';
import 'package:elios_app/core/widgets/overlays/crud_pop_up_menu.dart';
import 'package:elios_app/core/widgets/overlays/elios_alert_dialog.dart';
import 'package:elios_app/core/widgets/overlays/filter_overlay/user_filter.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_status_chip.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/plant_tabs.dart';
import 'package:elios_app/presentation/view/remote_settings/remote_settings_screen.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_list_cubit.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_list_state.dart';
import 'package:elios_app/core/widgets/shimmer/table_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../../core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/initializer.dart';

enum DevicelistStatus { total, online, offline, faults }

class DeviceList extends StatefulWidget {
  const DeviceList({
    super.key,
  });

  @override
  State<DeviceList> createState() => _DeviceListState();
}

class _DeviceListState extends State<DeviceList> {
  DevicelistStatus selectedStatus = DevicelistStatus.total;
  TextEditingController searchController = TextEditingController();

  @override 
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<dynamic> get filteredDevices {
    final cubit = context.read<DeviceListCubit>();
    List<dynamic> filtered = cubit.state.devices;
    
    // The API already handles status filtering, so we just return the devices
    // Search filtering is also handled by the API
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceListCubit, DeviceListState>(
      builder: (context, state) {
        final cubit = context.read<DeviceListCubit>();

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    StringKeys.devicelistText,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4A4A68),
                    ),
                  ),
                  Spacer(),
                  Expanded(
                    child: EliosSearchField(
                      controller: searchController,
                      onChanged: (value) {
                        cubit.search(value);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  // ✅ SHOW BUTTON ONLY IF allowDeviceCreation IS TRUE
                  if (localStorage.getUser()?.allowDeviceCreation ?? false)
                    CustomButton(
                      title: StringKeys.adddeviceText,
                      backgroundColor: AppColors.primary,
                      borderRadius: 10,
                      onTap: () {
                        showAddDeviceDialog(context);
                        // Device list will be refreshed automatically via parentContext when device is added
                      },
                    ),
                  // ✅ ADD SPACING ONLY IF BUTTON IS SHOWN
                  if (localStorage.getUser()?.allowDeviceCreation ?? false)
                    const SizedBox(width: 12),
          
                  UserFilter(
                    userRole: UserRole.admin,
                    isDashboardFilter: true,
                  ),
                ],
              ),
              SizedBox(height: 12),
              Divider(
                height: 1,
                color: const Color.fromARGB(255, 193, 193, 193),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Devicestatuschip(
                    title: StringKeys.totalText,
                    count: state.devices.length,
                    status: DevicelistStatus.total,
                    color: Colors.orange,
                    onTap: () {
                      setState(() => selectedStatus = DevicelistStatus.total);
                      cubit.filterByStatus(DeviceListStatus.total);
                    },
                    selectedStatus: selectedStatus,
                  ),
                  const SizedBox(width: 8),
                  Devicestatuschip(
                    title: StringKeys.onlinText,
                    count: state.devices.where((d) => d.status?.toLowerCase() == 'online').length,
                    status: DevicelistStatus.online,
                    color: Colors.green,
                    onTap: () {
                      setState(() => selectedStatus = DevicelistStatus.online);
                      cubit.filterByStatus(DeviceListStatus.online);
                    },
                    selectedStatus: selectedStatus,
                  ),
                  const SizedBox(width: 8),
                  Devicestatuschip(
                    title: StringKeys.offlineText,
                    count: state.devices.where((d) => d.status?.toLowerCase() == 'offline').length,
                    status: DevicelistStatus.offline,
                    color: Colors.grey,
                    onTap: () {
                      setState(() => selectedStatus = DevicelistStatus.offline);
                      cubit.filterByStatus(DeviceListStatus.offline);
                    },
                    selectedStatus: selectedStatus,
                  ),
                  const SizedBox(width: 8),
                  Devicestatuschip(
                    title: StringKeys.faultsText,
                    count: state.devices.where((d) => d.status?.toLowerCase() == 'fault' || d.status?.toLowerCase() == 'faults').length,
                    status: DevicelistStatus.faults,
                    color: Colors.red,
                    onTap: () {
                      setState(() => selectedStatus = DevicelistStatus.faults);
                      cubit.filterByStatus(DeviceListStatus.faults);
                    },
                    selectedStatus: selectedStatus,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: state.isLoading && filteredDevices.isEmpty
                          ? TableShimmer(
                              rowCount: 5,
                              columnCount: 10,
                              height: 400,
                            )
                          : filteredDevices.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.devices_outlined,
                                        size: 64,
                                        color: Colors.grey[400],
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        "No devices found",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey[600],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListingTable(
                                  scrollController: cubit.scrollController,
                                  columns: [
                    ListingColumn(
                      title: Text(StringKeys.sntext,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    ListingColumn(
                      title: Text(StringKeys.statusText,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    ListingColumn(
                      title: Text(StringKeys.deviceOwnerText,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    ListingColumn(
                      title: Text(StringKeys.deviceTypeText,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    ListingColumn(
                      title: Text(StringKeys.plantNameText,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    ListingColumn(
                      title: Text(StringKeys.sntext,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    ListingColumn(
                      title: Text(StringKeys.capacityText,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    ListingColumn(
                      title: Text(StringKeys.locationText,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    ListingColumn(
                      title: Text(StringKeys.wifiText,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    ListingColumn(
                      title: Text(StringKeys.actionsText,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  ],
                  rows: filteredDevices.asMap().entries.map((entry) {
                    int index = entry.key;
                    var device = entry.value;

                    return ListingRow(cells: [
                      ListingCell(
                        child: Text("${index + 1}",
                            style: const TextStyle(fontSize: 12)),
                      ),
                      ListingCell(
                        child: PlantIndicator(status: device.status ?? 'Unknown'),
                      ),
                      ListingCell(
                        child: _userCell(device.customerEmail ?? 'Unknown', AppImages.dummyUser),
                        alignment: Alignment.centerLeft,
                      ),
                      ListingCell(
                        child: Text(device.deviceType ?? '',
                            style: const TextStyle(fontSize: 12)),
                      ),
                      ListingCell(
                        child: Text(device.goodsName ?? 'Unknown',
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w500)),
                      ),
                      ListingCell(
                        child: Text(device.goodsId ?? '',
                            style: const TextStyle(fontSize: 12)),
                      ),
                      ListingCell(
                        child: Text("${device.capacity ?? 0} kW",
                            style: const TextStyle(fontSize: 12)),
                      ),
                      ListingCell(
                        child: Text(device.customerEmail ?? 'Unknown',
                            style: const TextStyle(fontSize: 12)),
                      ),
                      ListingCell(
                        child: Icon(Icons.wifi, size: 16, color: Colors.blue),
                      ),
                      ListingCell(
                        child: CrudPopUpMenu(
                          showDeleteIcon: false,
                          showEditIcon: false,
                          showViewIcon: true,
                          editText: StringKeys.remoteSetting,
                          onView: () {
                            if (device.goodsId != null && device.customerEmail != null) {
                              AppNavigation.pushNamed(
                                RouteName.deviceOverview,
                                extra: {
                                  'goodsId': device.goodsId!,
                                  'email': device.customerEmail!,
                                },
                              );
                            }
                           },
                          onEdit: () {
                            if (device.goodsId != null && device.customerEmail != null) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => RemoteSettingsScreen(
                                    serialNumber: device.goodsId ?? '',
                                    memberId: device.customerEmail ?? '',
                                  ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Device information missing'),
                                ),
                              );
                            }
                          },
                          onDelete: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return EliosAlertDialog(
                                  asset: AppImages.bin,
                                  title: StringKeys.deleteDevice,
                                  buttonText: StringKeys.deleteButtonText,
                                  subTitle: StringKeys.deleteDevicecontext,
                                  onTap: () {
                                    Navigator.pop(context);
                                    // Call delete device API
                                    if (device.goodsId != null) {
                                      cubit.deleteDevice(device.goodsId!);
                                    }
                                  },
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ]);
                  }).toList(),
                                ),
                    ),
                    // Pagination loading indicator
                    if (state.isLoading && filteredDevices.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Loading more devices...',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    // Show "No more devices" when reached max
                    if (state.hasReachedMax && filteredDevices.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'All devices loaded',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _userCell(String name, String avatarPath) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 12,
          backgroundImage: AssetImage(avatarPath),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            name,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

