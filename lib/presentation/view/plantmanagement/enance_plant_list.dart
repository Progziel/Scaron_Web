import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/media_widgets/show_image_widget.dart';
import 'package:elios_app/core/widgets/overlays/elios_alert_dialog.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_state.dart';
import 'package:elios_app/data/models/plant_model/plant_status.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/plant_status_chip.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/plant_tabs.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_cubit.dart';
import 'package:elios_app/core/widgets/shimmer/table_shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../core/widgets/listing_table/listing_table.dart';
import '../../../../core/widgets/pagination_widget.dart';
import '../../../core/widgets/filter_widget.dart';
import '../../../core/widgets/image_shell_component.dart';
import '../../../core/widgets/overlays/column_selector.dart';
import '../../../core/widgets/overlays/crud_pop_up_menu.dart';
import '../../../data/enums/filter_enums.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';

// Define TableColumn model
class TableColumn {
  final String id;
  final String titleKey;
  final double? fixedWidth;

  TableColumn({required this.id, required this.titleKey, this.fixedWidth});
}

class PlantList extends StatefulWidget {
  const PlantList({super.key});

  @override
  State<PlantList> createState() => _PlantListState();
}

class _PlantListState extends State<PlantList> {
  PlantStatus selectedStatus = PlantStatus.all;
  TextEditingController searchController = TextEditingController();

  // Column selector state
  late Set<String> selectedColumnIds;

  // Define all available columns
  final List<TableColumn> allColumns = [
    TableColumn(id: 'sn', titleKey: StringKeys.sntext, fixedWidth: 40),
    TableColumn(id: 'status', titleKey: StringKeys.plantstatus),
    TableColumn(id: 'name', titleKey: StringKeys.plantNameText),
    TableColumn(id: 'owner', titleKey: StringKeys.plantownerText),
    TableColumn(id: 'location', titleKey: StringKeys.locationText),
    TableColumn(id: 'todayYield', titleKey: StringKeys.todayYield),
    TableColumn(id: 'totalYield', titleKey: StringKeys.totalYield),
    TableColumn(id: 'capacity', titleKey: StringKeys.capacityText),
    TableColumn(id: 'actions', titleKey: StringKeys.actionsText),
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

  List<dynamic> get filteredPlants {
    final cubit = context.read<PlantListCubit>();
    return cubit.state.plants;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantListCubit, PlantListState>(
      builder: (context, state) {
        final cubit = context.read<PlantListCubit>();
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
                    StringKeys.plantList,
                    style:
                        AppStyles.subHeading(color: AppColors.themeTextDark2),
                  ),
                  const Spacer(),
                  Expanded(
                    child: EliosSearchField(
                      controller: searchController,
                      onChanged: (value) {
                        cubit.search(value);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  if ((localStorage.getUser()?.allowPlantCreation ?? false) &&
                      localStorage.getUser()?.role != UserRole.endUser)
                    CustomButton(
                      height: 45,
                      width: 200,
                      title: StringKeys.addPlanttext,
                      backgroundColor: AppColors.primary,
                      borderRadius: 10,
                      onTap: () async {
                        AppNavigation.pushReplacementNamed(RouteName.addplant);
                      },
                    ),
                  if ((localStorage.getUser()?.allowPlantCreation ?? false) &&
                      localStorage.getUser()?.role != UserRole.endUser)
                    const SizedBox(width: 12),
                  ImageShellComponent(
                    onTap: () {
                      showFilterDialog(
                        context: context,
                        filterType: FilterType.plant,
                        onApply: (filters) {
                          cubit.applyPlantFilters(filters);
                        },
                        onReset: () {
                          cubit.resetPlantFilters();
                        },
                      );
                    },
                    image: AppImages.filter,
                  ),
                  const SizedBox(width: 12),
                  // Column Selector Dropdown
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
              const SizedBox(height: 12),
              Row(
                children: [
                  Plantstatuschip(
                    title: StringKeys.totaltext,
                    count: state.plantsPaginate.totalCount,
                    status: PlantStatus.all,
                    color: Colors.orange,
                    onTap: () {
                      setState(() => selectedStatus = PlantStatus.all);
                      cubit.filterByStatus(PlantStatus.all);
                    },
                    selectedStatus: selectedStatus,
                  ),
                  const SizedBox(width: 8),
                  Plantstatuschip(
                    title: StringKeys.onlinText,
                    count: state.plants
                        .where((p) => p.status?.toLowerCase() == 'online')
                        .length,
                    status: PlantStatus.online,
                    color: Colors.green,
                    onTap: () {
                      setState(() => selectedStatus = PlantStatus.online);
                      cubit.filterByStatus(PlantStatus.online);
                    },
                    selectedStatus: selectedStatus,
                  ),
                  const SizedBox(width: 8),
                  Plantstatuschip(
                    title: StringKeys.offlineText,
                    count: state.plants
                        .where((p) => p.status?.toLowerCase() == 'offline')
                        .length,
                    status: PlantStatus.offline,
                    color: Colors.grey,
                    onTap: () {
                      setState(() => selectedStatus = PlantStatus.offline);
                      cubit.filterByStatus(PlantStatus.offline);
                    },
                    selectedStatus: selectedStatus,
                  ),
                  const SizedBox(width: 8),
                  Plantstatuschip(
                    title: StringKeys.faultsText,
                    count: state.plants
                        .where((p) =>
                            p.status?.toLowerCase() == 'fault' ||
                            p.status?.toLowerCase() == 'faults')
                        .length,
                    status: PlantStatus.faults,
                    color: Colors.red,
                    onTap: () {
                      setState(() => selectedStatus = PlantStatus.faults);
                      cubit.filterByStatus(PlantStatus.faults);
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
                      child: state.isLoading && filteredPlants.isEmpty
                          ? const TableShimmer(
                              rowCount: 5, columnCount: 9, height: 400)
                          : filteredPlants.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.eco_outlined,
                                          size: 64, color: Colors.grey[400]),
                                      const SizedBox(height: 16),
                                      Text(
                                        "No plants found",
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
                                  headerColor: const Color(0xffFAFAFA),
                                  // Dynamically build columns
                                  columns: allColumns
                                      .where((col) =>
                                          selectedColumnIds.contains(col.id))
                                      .map((col) => ListingColumn(
                                            fixedWidth: col.fixedWidth,
                                            title: TableTitleWidget(
                                                title: col.titleKey),
                                          ))
                                      .toList(),
                                  // Dynamically build rows
                                  rows: filteredPlants
                                      .asMap()
                                      .entries
                                      .map((entry) {
                                    int index = entry.key;
                                    var plant = entry.value;
                                    final currentPage =
                                        cubit.state.plantsPaginate.currentPage;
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
                                        case 'sn':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle: "$sn"),
                                          ));
                                          break;
                                        case 'status':
                                          cells.add(ListingCell(
                                            child: PlantIndicator(
                                                status:
                                                    plant.status ?? 'Unknown'),
                                          ));
                                          break;
                                        case 'name':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle:
                                                    plant.name ?? 'Unknown'),
                                          ));
                                          break;
                                        case 'owner':
                                          cells.add(ListingCell(
                                            child: _userCell(
                                              plant.customerName ?? 'Unknown',
                                              AppImages.dummyUser,
                                            ),
                                          ));
                                          break;
                                        case 'location':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle:
                                                    plant.address ?? 'Unknown'),
                                          ));
                                          break;
                                        case 'todayYield':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                              subTitle:
                                                  ConversionUtils.formatPower(
                                                      plant.todayYield),
                                            ),
                                          ));
                                          break;
                                        case 'totalYield':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                              subTitle:
                                                  ConversionUtils.formatPower(
                                                      plant.totalYield),
                                            ),
                                          ));
                                          break;
                                        case 'capacity':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                              subTitle:
                                                  ConversionUtils.formatPower(
                                                      plant.capacity),
                                            ),
                                          ));
                                          break;

                                        case 'actions':
                                          cells.add(ListingCell(
                                            child: CrudPopUpMenu(
                                              showDeleteBn: ((localStorage
                                                          .getUser()
                                                          ?.allowPlantCreation ??
                                                      false) &&
                                                  localStorage
                                                          .getUser()
                                                          ?.role !=
                                                      UserRole.endUser),
                                              showEditBn: ((localStorage
                                                          .getUser()
                                                          ?.allowPlantCreation ??
                                                      false) &&
                                                  localStorage
                                                          .getUser()
                                                          ?.role !=
                                                      UserRole.endUser),
                                              onView: () async {
                                                AppNavigation.goNamed(
                                                  RouteName.plantDetail,
                                                  pathParameters: {
                                                    'plantId': plant.id ?? ''
                                                  },
                                                  queryParameters: {
                                                    'autoId':
                                                        plant.autoID ?? '',
                                                    'email':
                                                        plant.customerEmail ??
                                                            '',
                                                    'plantName':
                                                        plant.name ?? '',
                                                    'sign': '',
                                                  },
                                                );
                                              },
                                              onEdit: () {
                                                AppNavigation.pushNamed(
                                                  RouteName.updatePlant,
                                                  pathParameters: {
                                                    'id': plant.name
                                                  },
                                                );
                                              },
                                              onDelete: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return EliosAlertDialog(
                                                      asset: AppImages.bin,
                                                      title: StringKeys
                                                          .deletePlatnText,
                                                      buttonText: StringKeys
                                                          .deletePlatncontext,
                                                      subTitle: StringKeys
                                                          .deletePlatntsubtitleText,
                                                      onTap: () {
                                                        Navigator.pop(context);
                                                        if (plant.autoID !=
                                                                null &&
                                                            plant.customerEmail !=
                                                                null) {
                                                          cubit.deletePlant(
                                                            autoId:
                                                                plant.autoID!,
                                                            memberId: plant
                                                                .customerEmail!,
                                                          );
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
                                        onTap: () async {
                                          AppNavigation.goNamed(
                                            RouteName.plantDetail,
                                            pathParameters: {
                                              'plantId': plant.id ?? ''
                                            },
                                            queryParameters: {
                                              'autoId': plant.autoID ?? '',
                                              'email':
                                                  plant.customerEmail ?? '',
                                              'plantName': plant.name ?? '',
                                              'sign': '',
                                            },
                                          );
                                        });
                                  }).toList(),
                                ),
                    ),
                    if (state.isLoading && filteredPlants.isNotEmpty)
                      const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                    AppColors.primary),
                              ),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Loading more plants...',
                              style:
                                  TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    if (state.plantsPaginate.totalCount > 0)
                      PaginationWidget(
                        currentPage: state.plantsPaginate.currentPage,
                        totalPages: state.plantsPaginate.totalPages > 0
                            ? state.plantsPaginate.totalPages
                            : 1,
                        totalItems: state.plantsPaginate.totalCount,
                        itemsPerPage: 10,
                        onPageChanged: (page) {
                          cubit.goToPage(page);
                        },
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
        CustomCircularImage(isBorder: true, path: avatarPath),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            name,
            style: cellStyle,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
