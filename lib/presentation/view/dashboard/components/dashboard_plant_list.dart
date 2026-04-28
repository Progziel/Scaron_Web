import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/core/widgets/overlays/crud_pop_up_menu.dart';
import 'package:elios_app/core/widgets/status_indicator.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_state.dart';
import 'package:elios_app/core/widgets/shimmer/table_shimmer.dart';
import '../../../../core/widgets/filter_widget.dart';
import '../../../../core/widgets/image_shell_component.dart';
import '../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../core/widgets/listing_table/listing_table.dart';
import '../../../../core/widgets/overlays/column_selector.dart';
import '../../../../core/widgets/pagination_widget.dart';
import '../../../../data/enums/filter_enums.dart';
import '../../../../navigation/app_navigation.dart';
import 'package:elios_app/core/widgets/overlays/elios_alert_dialog.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Table Column Model
// ─────────────────────────────────────────────────────────────────────────────
class TableColumn {
  final String id;
  final String titleKey;
  final double? fixedWidth;

  TableColumn({required this.id, required this.titleKey, this.fixedWidth});
}

class DashboardPlantList extends StatefulWidget {
  const DashboardPlantList({super.key});

  @override
  State<DashboardPlantList> createState() => _DashboardPlantListState();
}

class _DashboardPlantListState extends State<DashboardPlantList> {
  // ───── Column Selector State ─────
  late Set<String> selectedColumnIds;

  // ───── All Table Columns ─────
  final List<TableColumn> allColumns = [
    TableColumn(id: 'sno', titleKey: StringKeys.sNo, fixedWidth: 40),
    TableColumn(id: 'status', titleKey: StringKeys.plantstatus),
    TableColumn(id: 'name', titleKey: StringKeys.plantNameText),
    TableColumn(id: 'owner', titleKey: StringKeys.plantownerText),
    TableColumn(id: 'location', titleKey: StringKeys.location),
    TableColumn(id: 'capacity', titleKey: StringKeys.capacity),
    TableColumn(id: 'actions', titleKey: StringKeys.actions),
  ];

  @override
  void initState() {
    super.initState();
    selectedColumnIds =
        allColumns.map((c) => c.id).toSet(); // All selected by default
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantListCubit, PlantListState>(
      builder: (context, state) {
        final cubit = context.read<PlantListCubit>();
        final plants = state.plants;
        final bool showShimmer = state.isLoading && plants.isEmpty;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    StringKeys.recentPlatnList,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xff4A4A68),
                          fontSize: 20,
                        ),
                  ),
                  const Spacer(),
                  // Add Plant Button (conditional)
                  if ((localStorage.getUser()?.allowPlantCreation ?? false) &&
                      localStorage.getUser()?.role != UserRole.endUser)
                    CustomButton(
                      height: 45,
                      width: 200,
                      title: StringKeys.addPlanttext,
                      backgroundColor: AppColors.primary,
                      borderRadius: 10,
                      onTap: () {
                        AppNavigation.pushReplacementNamed(RouteName.addplant);
                      },
                    ),
                  if ((localStorage.getUser()?.allowPlantCreation ?? false) &&
                      localStorage.getUser()?.role != UserRole.endUser)
                    const Gap(10),
                  // Filter Icon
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
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: showShimmer
                          ? const TableShimmer(
                              rowCount: 5, columnCount: 7, height: 400)
                          : plants.isEmpty
                              ? Center(child: NoDataWidget(showRefresh: false))
                              : ListingTable(
                                  scrollController: cubit.scrollController,
                                  headerColor: const Color(0xffF5F5F5),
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
                                  rows: plants.asMap().entries.map((entry) {
                                    int index = entry.key;
                                    var plant = entry.value;
                                    final currentPage =
                                        cubit.state.plantsPaginate.currentPage;
                                    final itemsPerPage = 10;
                                    final sn =
                                        ((currentPage - 1) * itemsPerPage) +
                                            index +
                                            1;
                                    final text = plant.status ?? 'Unknown';
                                    final dotColor =
                                        text.toLowerCase() == 'online'
                                            ? const Color(0xff17B26A)
                                            : const Color(0xff4A4A68);
                                    final bgColor =
                                        text.toLowerCase() == 'online'
                                            ? const Color(0xffE0FFDD)
                                            : const Color(0xffE4E4E4);

                                    List<ListingCell> cells = [];

                                    for (var col in allColumns) {
                                      if (!selectedColumnIds.contains(col.id))
                                        continue;

                                      switch (col.id) {
                                        case 'sno':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                                subTitle: "$sn"),
                                          ));
                                          break;
                                        case 'status':
                                          cells.add(ListingCell(
                                            alignment: Alignment.center,
                                            child: Row(
                                              children: [
                                                const Spacer(),
                                                StatusIndicator(
                                                  label: text,
                                                  dotColor: dotColor,
                                                  bgColor: bgColor,
                                                ),
                                                const Spacer(),
                                              ],
                                            ),
                                          ));
                                          break;
                                        case 'name':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                              subTitle: plant.name ?? 'Unknown',
                                              maxLines: 1,
                                            ),
                                          ));
                                          break;
                                        case 'owner':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                              subTitle: plant.customerName ??
                                                  'Unknown',
                                              maxLines: 1,
                                            ),
                                          ));
                                          break;
                                        case 'location':
                                          cells.add(ListingCell(
                                            child: TableSubTitleWidget(
                                              subTitle:
                                                  plant.address ?? 'Unknown',
                                              maxLines: 1,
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
                                              showEditBn: ((localStorage
                                                          .getUser()
                                                          ?.allowPlantCreation ??
                                                      false) &&
                                                  localStorage
                                                          .getUser()
                                                          ?.role !=
                                                      UserRole.endUser),
                                              showDeleteBn: ((localStorage
                                                          .getUser()
                                                          ?.allowPlantCreation ??
                                                      false) &&
                                                  localStorage
                                                          .getUser()
                                                          ?.role !=
                                                      UserRole.endUser),
                                              onView: () {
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
                                                    'id': plant.name ?? ''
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
                                                          .deleteButtonTextPlant,
                                                      subTitle: StringKeys
                                                          .deletePlatntsubtitleText,
                                                      onTap: () {
                                                        Navigator.pop(context);
                                                        if (plant.autoID !=
                                                                null &&
                                                            plant.customerEmail !=
                                                                null) {
                                                          context
                                                              .read<
                                                                  PlantListCubit>()
                                                              .deletePlant(
                                                                autoId: plant
                                                                    .autoID!,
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
                                        onTap: () {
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
                    // Pagination loading
                    if (state.isLoading && plants.isNotEmpty)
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
                                    AppColors.primary),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Loading more plants...',
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    // Pagination widget
                    if (state.plantsPaginate.totalCount > 0)
                      PaginationWidget(
                        currentPage: state.plantsPaginate.currentPage,
                        totalPages: state.plantsPaginate.totalPages > 0
                            ? state.plantsPaginate.totalPages
                            : 1,
                        totalItems: state.plantsPaginate.totalCount,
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
