import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import '../../../../core/widgets/overlays/column_selector.dart';
import '../../../logic/users_management/user_overview/user_overview_cubit.dart';
import '../../../logic/users_management/user_overview/user_overview_state.dart';
import '../components/user_overview_status_chip.dart';


class UserDevicesScreen extends StatefulWidget {
  const UserDevicesScreen({super.key});

  @override
  State<UserDevicesScreen> createState() => _UserDevicesScreenState();
}

class _UserDevicesScreenState extends State<UserDevicesScreen> {
  // ───── COLUMN SELECTION STATE ─────
  late Set<String> selectedColumnIds;

  // ───── DEVICE COLUMNS ─────
  final List<ColumnItem> deviceColumns = [
    ColumnItem(id: 'sno', title: StringKeys.sNo),
    ColumnItem(id: 'type', title: StringKeys.deviceType),
    ColumnItem(id: 'sn', title: StringKeys.sn),
    ColumnItem(id: 'status', title: StringKeys.status),
    ColumnItem(id: 'owner', title: StringKeys.owner),
  ];

  @override
  void initState() {
    super.initState();
    selectedColumnIds = deviceColumns.map((c) => c.id).toSet();
  }

  void _toggle(String id) {
    setState(() {
      if (selectedColumnIds.contains(id)) {
        selectedColumnIds.remove(id);
      } else {
        selectedColumnIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserOverviewCubit, UserOverviewState>(
      builder: (context, state) {
        final inverterCount = state.deviceType == 'INVERTER' ? state.devices.length : 0;
        final batteryCount = state.deviceType == 'BATTERY' ? state.devices.length : 0;

        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Filter Chips + Column Selector
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  UserOverviewStatusChip(
                    label: 'Inverter',
                    count: inverterCount,
                    selected: state.deviceType == 'INVERTER',
                    onTap: () {
                      AppLogger.info('Switching to Inverter');
                      context.read<UserOverviewCubit>().changeDeviceType('INVERTER');
                    },
                  ),
                  const SizedBox(width: 8),
                  UserOverviewStatusChip(
                    label: 'Battery',
                    count: batteryCount,
                    selected: state.deviceType == 'BATTERY',
                    onTap: () {
                      context.read<UserOverviewCubit>().changeDeviceType('BATTERY');
                    },
                  ),
                  const SizedBox(width: 12),
                  // ───── COLUMN SELECTOR ─────
                  ColumnSelector(
                    columns: deviceColumns,
                    selectedIds: selectedColumnIds,
                    onToggle: _toggle,
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Table
              Expanded(
                child: state.devices.isEmpty
                    ? Center(child: NoDataWidget(showRefresh: false))
                    : ListingTable(
                        headerColor: const Color(0xffFAFAFA),
                        // ───── DYNAMIC COLUMNS ─────
                        columns: deviceColumns
                            .where((c) => selectedColumnIds.contains(c.id))
                            .map((c) => ListingColumn(title: TableTitleWidget(title: c.title)))
                            .toList(),
                        // ───── DYNAMIC ROWS ─────
                        rows: state.devices.asMap().entries.map((e) {
                          final device = e.value;
                          final index = e.key;
                          List<ListingCell> cells = [];

                          for (var col in deviceColumns) {
                            if (!selectedColumnIds.contains(col.id)) continue;
                            switch (col.id) {
                              case 'sno':
                                cells.add(ListingCell(
                                  child: TableSubTitleWidget(subTitle: '${index + 1}'),
                                ));
                                break;
                              case 'type':
                                cells.add(ListingCell(
                                  child: TableSubTitleWidget(subTitle: (device.deviceType ?? '-').toString()),
                                ));
                                break;
                              case 'sn':
                                cells.add(ListingCell(
                                  child: TableSubTitleWidget(
                                    subTitle: (device.goodsId ?? device.sn ?? '-').toString(),
                                  ),
                                ));
                                break;
                              case 'status':
                                cells.add(ListingCell(
                                  child: TableSubTitleWidget(subTitle: (device.status ?? '-').toString()),
                                ));
                                break;
                              case 'owner':
                                cells.add(ListingCell(
                                  child: TableSubTitleWidget(subTitle: (device.customerEmail ?? '-').toString()),
                                ));
                                break;
                            }
                          }

                          return ListingRow(cells: cells);
                        }).toList(),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}