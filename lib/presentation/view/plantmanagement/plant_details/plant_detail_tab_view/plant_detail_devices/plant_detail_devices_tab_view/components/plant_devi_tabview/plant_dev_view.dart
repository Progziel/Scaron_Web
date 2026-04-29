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
        ));
      }

      if (devices.isEmpty && !state.isLoading) {
        return NoDataWidget(
          showRefresh: false,
        );
      }
      return ListingTable(
        headerColor: Color(0xffF9F9F9),
        columns: [
          ListingColumn(
              title: TableTitleWidget(title: StringKeys.deviceIdText)),
          ListingColumn(
              title: TableTitleWidget(title: StringKeys.deviceNameText)),
          ListingColumn(
              title: TableTitleWidget(title: StringKeys.deviceTypeText)),
          ListingColumn(title: TableTitleWidget(title: StringKeys.power)),
          ListingColumn(title: TableTitleWidget(title: StringKeys.capacity)),
          ListingColumn(title: TableTitleWidget(title: StringKeys.actions)),
        ],
        rows: List.generate(devices.length, (index) {
          final device = devices[index];
          return ListingRow(
            cells: [
              ListingCell(
                child: TableSubTitleWidget(subTitle: device.autoId ?? ''),
              ),
              ListingCell(
                child: TableSubTitleWidget(subTitle: device.displayName),
              ),
              ListingCell(
                child: TableSubTitleWidget(subTitle: device.deviceType ?? ''),
              ),
              ListingCell(
                child: TableSubTitleWidget(
                    subTitle: device.currentPower.toString()),
              ),
              ListingCell(
                child:
                    TableSubTitleWidget(subTitle: device.capacity.toString()),
              ),
              ListingCell(
                child: Padding(
                  // ✅ REDUCE VERTICAL PADDING TO GIVE MORE SPACE TO BUTTON
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4),
                  child: EliosButton(
                    textSize: 12,
                    // ✅ INCREASE BUTTON HEIGHT TO PREVENT TEXT CLIPPING (allows for padding + text)
                    height: 40,

                    borderColor: AppColors.primary,
                    title: StringKeys.viewDetail,
                    onTap: () {
                      final sn = (device.goodsId?.isNotEmpty == true)
                          ? device.goodsId
                          : device.autoId;
                      if (sn != null &&
                          sn.isNotEmpty &&
                          device.customerEmail != null) {
                        AppNavigation.goNamed(
                          RouteName.deviceOverview,
                          queryParameters: {
                            'goodsId': sn,
                            'email': device.customerEmail!,
                            'status': device.status ?? '',
                          },
                        );
                      }
                    },
                  ),
                ),
              )
            ],
          );
        }),
      );
    });
  }
}
