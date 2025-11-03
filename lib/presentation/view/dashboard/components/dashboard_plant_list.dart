import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/overlays/crud_pop_up_menu.dart';
import 'package:elios_app/core/widgets/status_indicator.dart';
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
import '../../../../data/enums/filter_enums.dart';
import '../../../../navigation/app_navigation.dart';
import 'package:elios_app/core/widgets/overlays/elios_alert_dialog.dart';
 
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
                child: showShimmer
                    ? TableShimmer(
                        rowCount: 5,
                        columnCount: 9,
                        height: 400,
                      )
                    : plants.isEmpty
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
                            headerColor: Color(0xffF5F5F5),
                            columns: [
                              ListingColumn(
                                  title: const Text(
                                StringKeys.sNo,
                              )),
                              ListingColumn(
                                  title: const Text(
                                StringKeys.plantstatus,
                              )),
                              ListingColumn(
                                  title: const Text(
                                StringKeys.plantNameText,
                              )),
                              ListingColumn(
                                  title: const Text(
                                StringKeys.plantownerText,
                              )),
                              ListingColumn(
                                  title: const Text(
                                StringKeys.location,
                              )),
                              ListingColumn(
                                  title: const Text(
                                StringKeys.deviceTotalText,
                              )),
                              ListingColumn(
                                  title: const Text(
                                StringKeys.capacity,
                              )),
                              ListingColumn(
                                  title: const Text(
                                StringKeys.cratedDateText,
                              )),
                              ListingColumn(
                                  title: const Text(
                                StringKeys.actions,
                              )),
                            ],
                            rows: plants.asMap().entries.map((entry) {
                              int index = entry.key;
                              var plant = entry.value;
                              final text = plant.status ?? 'Unknown';
                              final dotColor = text.toLowerCase() == 'online'
                                  ? Color(0xff17B26A)
                                  : Color(0xff4A4A68);
                              final bgColor = text.toLowerCase() == 'online'
                                  ? Color(0xffE0FFDD)
                                  : Color(0xffE4E4E4);

                              return ListingRow(cells: [
                                ListingCell(child: Text("${index + 1}")),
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
                                  child: Text(
                                    plant.name ?? 'Unknown',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Color(0xffA3A3A3),
                                    ),
                                  ),
                                ),
                                ListingCell(
                                  child: _userCell(
                                      plant.customerEmail ?? 'Unknown',
                                      AppImages.dummyUser),
                                ),
                                ListingCell(
                                  child: Text(
                                    plant.address ?? 'Unknown',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Color(0xffA3A3A3),
                                    ),
                                  ),
                                ),
                                ListingCell(
                                  child: Text(
                                    "1", // Default device count
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Color(0xffA3A3A3),
                                    ),
                                  ),
                                ),
                                ListingCell(
                                  child: Text(
                                    "${plant.capacity ?? 0} kW",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Color(0xffA3A3A3),
                                    ),
                                  ),
                                ),
                                ListingCell(
                                  child: Text(
                                    "N/A", // Created date not available in API model
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Color(0xffA3A3A3),
                                    ),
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
                                          RouteName.addplant);
                                    },
                                    onDelete: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return EliosAlertDialog(
                                            asset: AppImages.bin,
                                            title: StringKeys.deletePlatnText,
                                            buttonText:
                                                StringKeys.deleteButtonText,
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
        CircleAvatar(
          radius: 14,
          backgroundImage: AssetImage(avatarPath),
        ),
        const SizedBox(width: 8),
        Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: Color(0xffA3A3A3),
          ),
        ),
      ],
    );
  }
}
