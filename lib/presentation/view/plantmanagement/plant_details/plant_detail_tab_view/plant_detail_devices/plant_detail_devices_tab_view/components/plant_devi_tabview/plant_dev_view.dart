import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_button.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_device/plant_device_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../../../core/widgets/app_indicator.dart';
import '../../../../../../../../../core/widgets/listing_table/listing_column.dart';

import '../../../../../../../../logic/plant_management/plant_device/plant_device_state.dart';
class PlantDetailDevicesBatteryTabView extends StatelessWidget {
  const PlantDetailDevicesBatteryTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantDeviceCubit, PlantDeviceState>(
      builder: (context, state) {
        final devices = state.devices ?? [];
        if (state.isLoading) {
          return const AppIndicator(size: 25,);
        }

        if (devices.isEmpty && !state.isLoading) {
          return NoDataWidget(
            onTap: () {
              context.read<PlantDeviceCubit>().loadDevices();
            },
          );
        }
        return ListingTable(
          headerColor: Color(0xffF9F9F9),
          columns: [
            ListingColumn(title: Text(StringKeys.deviceIdText)),
            ListingColumn(title: Text(StringKeys.deviceNameText)),
            ListingColumn(title: Text(StringKeys.deviceTypeText)),
            ListingColumn(title: Text(StringKeys.power)),
            ListingColumn(title: Text(StringKeys.capacity)),
            ListingColumn(title: Text(StringKeys.actions)),

          ],
          rows: List.generate(
          devices.length, (index) {
              final device = devices[index];
            return ListingRow(
              cells: [
                ListingCell(
                  child: Text(device.autoId ?? ''),
                ),
                ListingCell(
                  child:Text(device.displayName ?? ''),
                ),
                ListingCell(
                  child: Text(device.deviceType ?? ''),
                ),
                ListingCell(
                  child:Text(device.currentPower.toString()),
                ),
                ListingCell(
                  child:Text(device.capacity.toString()),
                ),
                ListingCell(
                child: Padding(
                  // ✅ REDUCE VERTICAL PADDING TO GIVE MORE SPACE TO BUTTON
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 4),
                  child: EliosButton(
                    textSize: 14,
                    // ✅ INCREASE BUTTON HEIGHT TO PREVENT TEXT CLIPPING (allows for padding + text)
                    height: 40,
                    borderColor: AppColors.primary,
                    title: StringKeys.viewDetail,
                    onTap: () {
                      //        AppNavigation.pushNamed(
                      //   RouteName.deviceOverview,
                      //   extra: DeviceArgs(
                      //     goodsId: device.goodsId ?? '',
                      //     email: device.customerEmail ?? '',
                      //     sign: signToPass,
                      //   ),
                      // );
                    },
                  ),
                ),
                )
              
              ],
            );
          }),
        );
      }
    );
  }
}
