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
import '../../../core/widgets/overlays/crud_pop_up_menu.dart';
import '../../../data/enums/filter_enums.dart';
import '../../../data/models/plant_model/plant_api_model.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';

class PlantList extends StatefulWidget {
  const PlantList({super.key});

  @override
  State<PlantList> createState() => _PlantListState();
}

class _PlantListState extends State<PlantList> {
  PlantStatus selectedStatus = PlantStatus.all;
  TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<dynamic> get filteredPlants {
    final cubit = context.read<PlantListCubit>();
    List<dynamic> filtered = cubit.state.plants;

    // The API already handles status filtering, so we just return the plants
    // Search filtering is also handled by the API
    return filtered;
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
                  Text(StringKeys.plantList,
                      style: AppStyles.subHeading(
                          color: AppColors.themeTextDark2)),
                  Spacer(),
                  Expanded(
                    child: EliosSearchField(
                      controller: searchController,
                      onChanged: (value) {
                        cubit.search(value);
                      },
                    ),
                  ),
                  // const SizedBox(width: 12),
                  // EliosDateRangePicker(
                  //   xAxis: -100,
                  //   onDateRangeSelected: (startDate, endDate) {},
                  // ),
                  const SizedBox(width: 12),
                  // ✅ SHOW BUTTON ONLY IF allowPlantCreation IS TRUE AND ROLE IS NOT END USER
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
                  // ✅ ADD SPACING ONLY IF BUTTON IS SHOWN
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
                ],
              ),
              SizedBox(
                height: 12,
              ),
              Divider(
                height: 1,
                color: const Color.fromARGB(255, 193, 193, 193),
              ),
               SizedBox(
                height: 12,
              ),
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
                          ? TableShimmer(
                              rowCount: 5,
                              columnCount: 9,
                              height: 400,
                            )
                          : filteredPlants.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.eco_outlined,
                                        size: 64,
                                        color: Colors.grey[400],
                                      ),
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
                                  headerColor: Color(0xffFAFAFA),
                                  columns: [
                              ListingColumn(
                                fixedWidth: 40,
                                  title: TableTitleWidget(title:  StringKeys.sntext,
                                  )),
                              ListingColumn(
                                  title: TableTitleWidget( title: StringKeys.plantstatus,
                                     )),
                              ListingColumn(
                                  title: TableTitleWidget( title: StringKeys.plantNameText,
                                     )),
                              ListingColumn(
                                  title: TableTitleWidget( title: StringKeys.plantownerText,
                                      )),
                              ListingColumn(
                                  title: TableTitleWidget( title: StringKeys.locationText,
                                      )),
                              ListingColumn(
                                  title: TableTitleWidget( title: StringKeys.todayYield,
                                    )),
                                      ListingColumn(
                                  title: TableTitleWidget( title: StringKeys.totalYield,
                                    )),
                              ListingColumn(
                                  title: TableTitleWidget( title: StringKeys.capacityText,
                                      )),
                             
                              ListingColumn(
                                
                                  title: TableTitleWidget( title: StringKeys.actionsText,
                                     )),
                            ],
                            rows: filteredPlants.asMap().entries.map((entry) {
                              int index = entry.key;
                              var plant = entry.value;
                              // Calculate SN based on current page: page 1 = 1-10, page 2 = 11-20, etc.
                              final currentPage = cubit.state.plantsPaginate.currentPage;
                              final itemsPerPage = 10;
                              final sn = ((currentPage - 1) * itemsPerPage) + index + 1;

                              return ListingRow(cells: [
                                ListingCell(
                                    child:
                                        TableSubTitleWidget(subTitle:  "$sn", )),
                                ListingCell(
                                    child: PlantIndicator(
                                        status: plant.status ?? 'Unknown')),
                                ListingCell(
                                    child: TableSubTitleWidget(subTitle:  plant.name ?? 'Unknown',
                                       )),
                                ListingCell(
                                  child: _userCell(
                                      plant.customerName ?? 'Unknown',
                                      AppImages.dummyUser),
                                ),
                                ListingCell(
                                    child: TableSubTitleWidget(subTitle:  plant.address ?? 'Unknown',
                                        )),
                                ListingCell(
                                    child: TableSubTitleWidget(subTitle: ConversionUtils.formatPower(plant.todayYield)
                                       )), 
                                       ListingCell(
                                    child: TableSubTitleWidget(subTitle:  ConversionUtils.formatPower(plant.totalYield)
                                       )),
                                ListingCell(
                                    child: TableSubTitleWidget(subTitle:  ConversionUtils.formatPower(plant.capacity) 
                                       )),
                            
                                ListingCell(
                                    child: CrudPopUpMenu(
                                  onView: () async {
                                 
                                    AppNavigation.pushNamed(
                                      RouteName.plantDetail,
                                      pathParameters: {
                                        'plantId': plant.id ?? ''
                                      }, 
                                      extra: PlantOverviewArgs(
                                        plantId: plant.id ?? '',
                                        autoId: plant.autoID ?? '',
                                        email: plant.customerEmail ?? '',
                                        plantName: plant.name ?? '',
                                        sign:
                                            '43656afe813682cdb2b3569928181521',
                                      ),
                                    );
                                 
                                  },
                                  onEdit: () {
                                    AppNavigation.pushNamed(
                                        RouteName.updatePlant,
                                        pathParameters: {'id': plant.name});
                                  },
                                  onDelete: () {
                                    showDialog(
                                        context: context,
                                        builder: (context) {
                                          return EliosAlertDialog(
                                            asset: AppImages.bin,
                                            title: StringKeys.deletePlatnText,
                                            buttonText:
                                                StringKeys.deletePlatncontext,
                                            subTitle: StringKeys
                                                .deletePlatntsubtitleText,
                                            onTap: () {
                                              Navigator.pop(context);

                                              if (plant.autoID != null &&
                                                  plant.customerEmail != null) {
                                                cubit.deletePlant(
                                                  autoId: plant.autoID!,
                                                  memberId:
                                                      plant.customerEmail!,
                                                );
                                              }
                                            },
                                          );
                                        });
                                  },
                                )),
                              ]);
                            }).toList(),
                                ),
                    ),
                    // Pagination loading indicator
                    if (state.isLoading && filteredPlants.isNotEmpty)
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
                              'Loading more plants...',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    // Pagination widget at bottom - show always when there are items
                    if (state.plantsPaginate.totalCount > 0)
                      PaginationWidget(
                        currentPage: state.plantsPaginate.currentPage,
                        totalPages: state.plantsPaginate.totalPages > 0 ? state.plantsPaginate.totalPages : 1,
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
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomCircularImage(isBorder: true,path: avatarPath,),
        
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
