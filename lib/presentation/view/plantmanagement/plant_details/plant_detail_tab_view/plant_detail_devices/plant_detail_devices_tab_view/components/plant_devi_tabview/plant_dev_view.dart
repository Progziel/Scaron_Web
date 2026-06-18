import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_button.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_device/plant_device_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../../../../../navigation/app_navigation.dart';
import '../../../../../../../../../navigation/route_name.dart';
import '../../../../../../../../logic/plant_management/plant_device/plant_device_state.dart';

class PlantDetailDevicesBatteryTabView extends StatelessWidget {
  const PlantDetailDevicesBatteryTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantDeviceCubit, PlantDeviceState>(
      builder: (context, state) {
        final devices = state.devices ?? [];
        if (state.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        }

        if (devices.isEmpty && !state.isLoading) {
          return const NoDataWidget(
            showRefresh: false,
          );
        }

        return ListingTable(
          headerColor: const Color(0xffF9F9F9),
          columns: [
            ListingColumn(
                title: TableTitleWidget(title: StringKeys.deviceIdText)),
            // ListingColumn(
            //     title: TableTitleWidget(title: StringKeys.deviceNameText)),
            ListingColumn(
                title: TableTitleWidget(title: StringKeys.deviceTypeText)),
            ListingColumn(
                title: TableTitleWidget(title: StringKeys.totalYield)),
            ListingColumn(title: TableTitleWidget(title: StringKeys.capacity)),
            ListingColumn(title: TableTitleWidget(title: StringKeys.actions)),
          ],
          rows: List.generate(devices.length, (index) {
            final device = devices[index];

            // Shared navigation method used for both row hits and button hits
            void navigateToDetails() {
              final sn = (device.goodsId?.isNotEmpty == true)
                  ? device.goodsId
                  : device.autoId;
              if (sn != null && sn.isNotEmpty && device.customerEmail != null) {
                AppNavigation.goNamed(
                  RouteName.deviceOverview,
                  queryParameters: {
                    'goodsId': sn,
                    'email': device.customerEmail!,
                    'status': device.status ?? '',
                  },
                );
              }
            }

            // Helper to make the cell text content respond to taps across the whole block area
            Widget buildClickableCell(Widget child) {
              return InkWell(
                onTap: navigateToDetails,
                child: child,
              );
            }

            return ListingRow(
              cells: [
                ListingCell(
                  child: buildClickableCell(
                      TableSubTitleWidget(subTitle: device.autoId ?? '')),
                ),
                // ListingCell(
                //   child: buildClickableCell(
                //       TableSubTitleWidget(subTitle: device.displayName)),
                // ),
                ListingCell(
                  child: buildClickableCell(
                      TableSubTitleWidget(subTitle: device.deviceType ?? '')),
                ),
                ListingCell(
                  child: buildClickableCell(
                      TableSubTitleWidget(subTitle: device.totalYield ?? '')),
                ),
                ListingCell(
                  child: buildClickableCell(
                      TableSubTitleWidget(subTitle: device.capacity ?? '')),
                ),
                ListingCell(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 4),
                    child: EliosButton(
                      textSize: 12,
                      height: 40,
                      borderColor: AppColors.primary,
                      title: StringKeys.viewDetail,
                      onTap: navigateToDetails,
                    ),
                  ),
                )
              ],
            );
          }),
        );
      },
    );
  }
}
