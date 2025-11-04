import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/widgets/elios_common_card.dart';
import '../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../core/widgets/listing_table/listing_table.dart';
import '../../../../core/widgets/table_title_widget.dart';
import '../../../logic/users_management/user_overview/user_overview_cubit.dart';
import '../../../logic/users_management/user_overview/user_overview_state.dart';
import '../components/user_overview_status_chip.dart';

class UserDevicesScreen extends StatelessWidget {
  const UserDevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return BlocBuilder<UserOverviewCubit,UserOverviewState>(
      builder: (context,state) {
            final inverterCount =
        state.deviceType == 'INVERTER' ? state.devices.length : 0;
    final batteryCount =
        state.deviceType == 'BATTERY' ? state.devices.length : 0;
        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                UserOverviewStatusChip(
                    label: 'Inverter',
                    count: inverterCount,
                    selected: state.deviceType == 'INVERTER',
                    onTap: () {
                      AppLogger.info('asasd');
                      context
                          .read<UserOverviewCubit>()
                          .changeDeviceType('INVERTER');
                    }),
                const SizedBox(width: 8),
                UserOverviewStatusChip(
                    label: 'Battery',
                    count: batteryCount,
                    selected: state.deviceType == 'BATTERY',
                    onTap: () {
                      context.read<UserOverviewCubit>().changeDeviceType('BATTERY');
                    }),
              ]),
              const SizedBox(height: 10),
              Expanded(
                child: state.devices.isEmpty
                    ? Center(
                        child: Text(
                          'No devices found',
                          style: headingStyle,
                        ),
                      )
                    : ListingTable(
                        headerColor: const Color(0xffFAFAFA),
                        columns: [
                          ListingColumn(
                              title: TableTitleWidget(
                            title: StringKeys.sNo,
                          )),
                          ListingColumn(
                              title:
                                  TableTitleWidget(title: StringKeys.deviceType)),
                          ListingColumn(
                              title: TableTitleWidget(
                            title: StringKeys.sn,
                          )),
                          ListingColumn(
                              title: TableTitleWidget(title: StringKeys.status)),
                          ListingColumn(
                              title: TableTitleWidget(title: StringKeys.owner)),
                        ],
                        rows: state.devices
                            .asMap()
                            .entries
                            .map((e) => ListingRow(cells: [
                                  ListingCell(
                                      child: TableSubTitleWidget(
                                    subTitle: '${e.key + 1}',
                                  )),
                                  ListingCell(
                                      child: TableSubTitleWidget(
                                    subTitle:
                                        (e.value.deviceType ?? '-').toString(),
                                  )),
                                  ListingCell(
                                      child: TableSubTitleWidget(
                                    subTitle: (e.value.goodsId ?? e.value.sn ?? '-')
                                        .toString(),
                                  )),
                                  ListingCell(
                                      child: TableSubTitleWidget(
                                    subTitle: (e.value.status ?? '-').toString(),
                                  )),
                                  ListingCell(
                                      child: TableSubTitleWidget(
                                    subTitle:
                                        (e.value.customerEmail ?? '-').toString(),
                                  )),
                                ]))
                            .toList(),
                      ),
              ),
            ],
          ),
        );
      }
    );
  }
}