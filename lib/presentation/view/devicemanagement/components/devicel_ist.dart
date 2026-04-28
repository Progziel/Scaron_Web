import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/overlays/add_device_dialog.dart';
import 'package:elios_app/core/widgets/overlays/crud_pop_up_menu.dart';
import 'package:elios_app/core/widgets/overlays/elios_alert_dialog.dart';
import 'package:elios_app/core/widgets/pagination_widget.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_status_chip.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/plant_tabs.dart';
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
import 'package:elios_app/data/models/user_model/user_model.dart';
import '../../../../core/widgets/overlays/column_selector.dart';

class TableColumn {
  final String id;
  final String titleKey;
  final double? fixedWidth;

  TableColumn({required this.id, required this.titleKey, this.fixedWidth});
}

enum DevicelistStatus { total, online, offline, faults }

class DeviceList extends StatefulWidget {
  const DeviceList({super.key});

  @override
  State<DeviceList> createState() => _DeviceListState();
}

class _DeviceListState extends State<DeviceList> {
  DevicelistStatus selectedStatus = DevicelistStatus.total;
  TextEditingController searchController = TextEditingController();

  // ───── Column Selector State ─────
  late Set<String> selectedColumnIds;

  // ───── All Table Columns ─────
  final List<TableColumn> allColumns = [
    TableColumn(id: StringKeys.sn, titleKey: StringKeys.sntext, fixedWidth: 40),
    TableColumn(id: StringKeys.statusText, titleKey: StringKeys.statusText),
    TableColumn(id: StringKeys.owner, titleKey: StringKeys.deviceOwnerText),
    TableColumn(id: StringKeys.type, titleKey: StringKeys.deviceTypeText),
    TableColumn(id: StringKeys.goodsId, titleKey: StringKeys.sntext),
    TableColumn(id: StringKeys.capacity, titleKey: StringKeys.capacityText),
    TableColumn(id: StringKeys.location, titleKey: StringKeys.locationText),
    TableColumn(id: StringKeys.actions, titleKey: StringKeys.actionsText),
  ];

  @override
  void initState() {
    super.initState();
    selectedColumnIds =
        allColumns.map((c) => c.id).toSet(); // All selected by default
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<dynamic> get filteredDevices {
    final cubit = context.read<DeviceListCubit>();
    return cubit.state.devices;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceListCubit, DeviceListState>(
      builder: (context, state) {
        final cubit = context.read<DeviceListCubit>();

        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text("Device List", style: AppStyles.subHeading()),
                  const Spacer(),
                  Expanded(
                    child: EliosSearchField(
                      controller: searchController,
                      onChanged: (value) => cubit.search(value),
                    ),
                  ),
                  const SizedBox(width: 12),
                  if ((localStorage.getUser()?.allowDeviceCreation ?? false) &&
                      localStorage.getUser()?.role != UserRole.endUser)
                    CustomButton(
                      height: 50,
                      title: StringKeys.adddeviceText,
                      backgroundColor: AppColors.primary,
                      onTap: () {
                        showAddDeviceDialog(context, parentContext: context);
                      },
                    ),
                  if ((localStorage.getUser()?.allowDeviceCreation ?? false) &&
                      localStorage.getUser()?.role != UserRole.endUser)
                    const SizedBox(width: 12),
                  // ───── COLUMN SELECTOR ─────
                  ColumnSelector(
                    columns: allColumns
                        .map((c) => ColumnItem(id: c.id, title: c.titleKey))
                        .toList(),
                    selectedIds: selectedColumnIds,
                    onToggle: (value) {
                      setState(() {
                        if (selectedColumnIds.contains(value)) {
                          selectedColumnIds.remove(value);
                        } else {
                          selectedColumnIds.add(value);
                        }
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(
                  height: 1, color: Color.fromARGB(255, 193, 193, 193)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Devicestatuschip(
                    title: StringKeys.totalText,
                    count: state.recordsCount,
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
                    count: state.onlineCount,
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
                    count: state.offlineCount,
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
                    count: state.faultCount,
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
                          ? const TableShimmer(
                              rowCount: 5, columnCount: 10, height: 400)
                          : filteredDevices.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.devices_outlined,
                                          size: 64, color: Colors.grey[400]),
                                      const SizedBox(height: 16),
                                      Text(
                                        StringKeys.noDevicesFound,
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey[600],
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                )
                              : ListingTable(
                                  scrollController: cubit.scrollController,
                                  headerColor: const Color(0xffFAFAFA),
                                  // ───── DYNAMIC COLUMNS ─────
                                  columns: allColumns
                                      .where((col) =>
                                          selectedColumnIds.contains(col.id))
                                      .map((col) => ListingColumn(
                                            fixedWidth: col.fixedWidth,
                                            title: TableTitleWidget(
                                                title: col.titleKey),
                                          ))
                                      .toList(),
                                  // ───── DYNAMIC ROWS ─────
                                  rows: filteredDevices
                                      .asMap()
                                      .entries
                                      .map((entry) {
                                    int index = entry.key;
                                    var device = entry.value;
                                    final currentPage = cubit.state.currentPage;
                                    final itemsPerPage = 10;
                                    final sn =
                                        ((currentPage - 1) * itemsPerPage) +
                                            index +
                                            1;

                                    List<ListingCell> cells = [];

                                    for (var col in allColumns) {
                                      if (!selectedColumnIds.contains(col.id))
                                        continue;

                                      switch (col.id) {
                                        case StringKeys.sn:
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle: "$sn"),
                                          ));
                                          break;
                                        case StringKeys.status:
                                          cells.add(ListingCell(
                                            child: PlantIndicator(
                                                status:
                                                    device.status ?? 'Unknown'),
                                          ));
                                          break;
                                        case StringKeys.owner:
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle: device.customerName ??
                                                    'Unknown'),
                                          ));
                                          break;
                                        case StringKeys.type:
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle:
                                                    device.deviceType ?? ''),
                                          ));
                                          break;
                                        case StringKeys.goodsId:
                                          final sn =
                                              (device.goodsId?.isNotEmpty ==
                                                      true)
                                                  ? device.goodsId
                                                  : device.autoId;
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle: sn ?? ''),
                                          ));
                                          break;
                                        case StringKeys.capacity:
                                          String capacityText =
                                              ConversionUtils.formatPower(
                                                  device.capacity);
                                          final type = (device.deviceType ?? '')
                                              .toUpperCase();
                                          if (type == 'INVERTER') {
                                            capacityText = '-';
                                          } else if (type == 'BATTERY') {
                                            capacityText =
                                                '${device.capacity ?? "0"} W';
                                          }

                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle: capacityText),
                                          ));
                                          break;
                                        case StringKeys.location:
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle: device.address ??
                                                    StringKeys.location),
                                          ));
                                          break;
                                        case StringKeys.actions:
                                          cells.add(ListingCell(
                                            child: CrudPopUpMenu(
                                              showDeleteIcon: true,
                                              showEditIcon: true,
                                              showViewIcon: true,
                                              showDeleteBn: ((localStorage
                                                          .getUser()
                                                          ?.allowDeviceCreation ??
                                                      false) &&
                                                  localStorage
                                                          .getUser()
                                                          ?.role !=
                                                      UserRole.endUser),
                                              showEditBn: ((localStorage
                                                          .getUser()
                                                          ?.allowDeviceCreation ??
                                                      false) &&
                                                  localStorage
                                                          .getUser()
                                                          ?.role !=
                                                      UserRole.endUser &&
                                                  (device.deviceType ?? '')
                                                          .toUpperCase() !=
                                                      'BATTERY'),
                                              editText:
                                                  StringKeys.remoteSetting,
                                              editIcon: Icons.wifi_outlined,
                                              onView: () {
                                                final sn = (device.goodsId
                                                            ?.isNotEmpty ==
                                                        true)
                                                    ? device.goodsId
                                                    : device.autoId;
                                                if (sn != null &&
                                                    sn.isNotEmpty &&
                                                    device.customerEmail !=
                                                        null) {
                                                  AppNavigation.pushNamed(
                                                    RouteName.deviceOverview,
                                                    extra: {
                                                      StringKeys.goodsId: sn,
                                                      StringKeys.email:
                                                          device.customerEmail!,
                                                      'status': device.status,
                                                    },
                                                  );
                                                }
                                              },
                                              onEdit: () {
                                                final sn = (device.goodsId
                                                            ?.isNotEmpty ==
                                                        true)
                                                    ? device.goodsId
                                                    : device.autoId;
                                                if (sn != null &&
                                                    sn.isNotEmpty &&
                                                    device.customerEmail !=
                                                        null) {
                                                  AppNavigation.pushNamed(
                                                    RouteName.remotesetting,
                                                    queryParameters: {
                                                      'serialNumber': sn,
                                                      'memberId': device
                                                              .customerEmail ??
                                                          '',
                                                    },
                                                  );
                                                } else {
                                                  showCustomSnackbar(
                                                      context: context,
                                                      message: StringKeys
                                                          .deviceInfoMissing);
                                                }
                                              },
                                              onDelete: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return EliosAlertDialog(
                                                      asset: AppImages.bin,
                                                      title: StringKeys
                                                          .deleteDevice,
                                                      buttonText: StringKeys
                                                          .deleteButtonText,
                                                      subTitle: StringKeys
                                                          .deleteDevicecontext,
                                                      onTap: () {
                                                        Navigator.pop(context);
                                                        final sn = (device
                                                                    .goodsId
                                                                    ?.isNotEmpty ==
                                                                true)
                                                            ? device.goodsId
                                                            : device.autoId;
                                                        if (sn != null &&
                                                            sn.isNotEmpty) {
                                                          cubit
                                                              .deleteDevice(sn);
                                                        }
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                          ));
                                          break;
                                      }
                                    }

                                    return ListingRow(
                                        cells: cells,
                                        onTap: () {
                                          final sn =
                                              (device.goodsId?.isNotEmpty ==
                                                      true)
                                                  ? device.goodsId
                                                  : device.autoId;
                                          if (sn != null &&
                                              sn.isNotEmpty &&
                                              device.customerEmail != null) {
                                            AppNavigation.goNamed(
                                              RouteName.deviceOverview,
                                              queryParameters: {
                                                'goodsId': device.goodsId!,
                                                'email': device.customerEmail!,
                                                'status': device.status ?? '',
                                              },
                                            );
                                            // AppNavigation.pushNamed(
                                            //   RouteName.deviceOverview,
                                            //   extra: {
                                            //     StringKeys.goodsId: sn,
                                            //     StringKeys.email:
                                            //         device.customerEmail!,
                                            //     'status': device.status,
                                            //   },
                                            // );
                                          }
                                        });
                                  }).toList(),
                                ),
                    ),
                    // Pagination loading
                    if (state.isLoading && filteredDevices.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.primary)),
                            ),
                            const SizedBox(width: 12),
                            Text(StringKeys.loadingText,
                                style: TextStyle(
                                    fontSize: 14, color: Colors.grey[600])),
                          ],
                        ),
                      ),
                    // Pagination widget
                    if (state.recordsCount > 0)
                      PaginationWidget(
                        currentPage: state.currentPage,
                        totalPages: state.totalPages > 0 ? state.totalPages : 1,
                        totalItems: state.recordsCount,
                        itemsPerPage: 10,
                        onPageChanged: (page) => cubit.goToPage(page),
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
}
