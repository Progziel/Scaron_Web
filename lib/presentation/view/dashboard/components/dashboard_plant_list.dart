import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/media_widgets/show_image_widget.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/core/widgets/overlays/crud_pop_up_menu.dart';
import 'package:elios_app/core/widgets/status_indicator.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import 'package:elios_app/data/models/plant_model/plant_api_model.dart';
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
import '../../../../core/widgets/pagination_widget.dart';
import '../../../../data/enums/filter_enums.dart';
import '../../../../navigation/app_navigation.dart';
import 'package:elios_app/core/widgets/overlays/elios_alert_dialog.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
 
class DashboardPlantList extends StatelessWidget {
  const DashboardPlantList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantListCubit, PlantListState>(
      builder: (context, state) {
        final cubit = context.read<PlantListCubit>();
        final plants = state.plants;
        
        // Show shimmer only when loading and no cached data
        final bool showShimmer = state.isLoading && plants.isEmpty;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.withOpacity(0.3),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    StringKeys.recentPlatnList,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Color(0xff4A4A68),
                          fontSize: 20,
                        ),
                  ),
                  Spacer(),
                  // ✅ SHOW BUTTON ONLY IF allowPlantCreation IS TRUE AND ROLE IS NOT END USER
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
                    Gap(10),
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
              const SizedBox(height: 12),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: showShimmer
                          ? TableShimmer(
                              rowCount: 5,
                              columnCount: 9,
                              height: 400,
                            )
                          : plants.isEmpty
                              ? Center(
                                  child: NoDataWidget(showRefresh: false,)
                                )
                              : ListingTable(
                                  scrollController: cubit.scrollController,
                                  headerColor: Color(0xffF5F5F5),
                            columns: [
                              ListingColumn(
                                fixedWidth: 40,
                                  title: const TableTitleWidget(
                             title:    StringKeys.sNo,
                              )),
                              ListingColumn(
                                  title: const TableTitleWidget(
                               title:  StringKeys.plantstatus,
                              )),
                              ListingColumn(
                                  title: const TableTitleWidget(
                              title:   StringKeys.plantNameText,
                              )),
                              ListingColumn(
                                  title: const TableTitleWidget(
                               title:  StringKeys.plantownerText,
                              )),
                              ListingColumn(
                                  title: const TableTitleWidget(
                               title:  StringKeys.location,
                              )),
                             
                              ListingColumn(
                                  title: const TableTitleWidget(
                               title:  StringKeys.capacity,
                              )),
                             
                              ListingColumn(
                                  title: const TableTitleWidget(
                              title:   StringKeys.actions,
                              )),
                            ],
                            rows: plants.asMap().entries.map((entry) {
                              int index = entry.key;
                              var plant = entry.value;
                              // Calculate SN based on current page: page 1 = 1-10, page 2 = 11-20, etc.
                              final currentPage = cubit.state.plantsPaginate.currentPage;
                              final itemsPerPage = 10;
                              final sn = ((currentPage - 1) * itemsPerPage) + index + 1;
                              final text = plant.status ?? 'Unknown';
                              final dotColor = text.toLowerCase() == 'online'
                                  ? Color(0xff17B26A)
                                  : Color(0xff4A4A68);
                              final bgColor = text.toLowerCase() == 'online'
                                  ? Color(0xffE0FFDD)
                                  : Color(0xffE4E4E4);

                              return ListingRow(cells: [
                                ListingCell(child: TableSubTitleWidget(subTitle:  "$sn")),
                                ListingCell(
                                  alignment: Alignment.center,
                                  child: Row(
                                    children: [
                                      Spacer(),
                                      StatusIndicator(
                                        label: text,
                                        dotColor: dotColor,
                                        bgColor: bgColor,
                                      ),
                                      Spacer(),
                                    ],
                                  ),
                                ),
                                ListingCell(
                                  child: TableSubTitleWidget(
                                  subTitle:   plant.name ?? 'Unknown',
                                  maxLines: 1,
                                   
                                  ),
                                ),
                                ListingCell(
                                  child: TableSubTitleWidget(
                                  subTitle:   plant.customerName ?? 'Unknown',
                                  maxLines: 1,
                                   
                                  ),
                                ),
                                ListingCell(
                                  child: TableSubTitleWidget(
                                   subTitle:  plant.address ?? 'Unknown',
                                   maxLines: 1,
                                  
                                  ),
                                ),
                                
                                ListingCell(
                                  child: TableSubTitleWidget(
                                  subTitle: ConversionUtils.formatPower(plant.capacity)  
                                    
                                  ),
                                ),
                               
                                ListingCell(
                                  child: CrudPopUpMenu(
                                    onView: () {
                                    AppNavigation.pushNamed(
                                      RouteName.plantDetail,
                                      pathParameters: {
                                        'plantId': plant.id ?? ''
                                      }, // <-- URL param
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
                                        pathParameters: {'id': plant.name ?? ''});
                                    },
                                    onDelete: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return EliosAlertDialog(
                                            asset: AppImages.bin,
                                            title: StringKeys.deletePlatnText,
                                            buttonText:
                                                StringKeys.deleteButtonTextPlant,
                                            subTitle: StringKeys
                                                .deletePlatntsubtitleText,
                                            onTap: () {
                                              Navigator.pop(context);
                                              // Call delete plant API
                                              if (plant.autoID != null &&
                                                  plant.customerEmail != null) {
                                                context
                                                    .read<PlantListCubit>()
                                                    .deletePlant(
                                                      autoId: plant.autoID!,
                                                      memberId:
                                                          plant.customerEmail!,
                                                    );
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
      children: [
       CustomCircularImage(isBorder: true,path: avatarPath,),
        const SizedBox(width: 8),
        TableSubTitleWidget(
         subTitle:  name,
         
        ),
      ],
    );
  }
}
