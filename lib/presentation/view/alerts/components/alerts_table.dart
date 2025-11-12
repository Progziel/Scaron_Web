import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/elios_status_chip.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_cubit.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_state.dart';
import 'package:elios_app/data/models/alerts_model/alert_model.dart';

import '../../../../core/widgets/overlays/column_selector.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Table Column Model
// ─────────────────────────────────────────────────────────────────────────────
class TableColumn {
  final String id;
  final String titleKey;
  final double? fixedWidth;

  TableColumn({required this.id, required this.titleKey, this.fixedWidth});
}

class AlertsTable extends StatefulWidget {
  const AlertsTable({super.key});

  @override
  State<AlertsTable> createState() => _AlertsTableState();
}

class _AlertsTableState extends State<AlertsTable> {
  TextEditingController searchController = TextEditingController();

  // ───── Column Selector State ─────
  late Set<String> selectedColumnIds;

  // ───── All Table Columns ─────
  final List<TableColumn> allColumns = [
    TableColumn(id: 'time', titleKey: StringKeys.timeStampText),
    TableColumn(id: 'sn', titleKey: StringKeys.sntext),
    TableColumn(id: 'deviceType', titleKey: StringKeys.deviceTypeText),
    TableColumn(id: 'plantName', titleKey: StringKeys.plantNameText),
    TableColumn(id: 'userName', titleKey: StringKeys.userNameText),
    TableColumn(id: 'alarmDetails', titleKey: StringKeys.alarmDetailsText),
    TableColumn(id: 'status', titleKey: StringKeys.statusText),
    TableColumn(id: 'actions', titleKey: StringKeys.actionsText),
  ];

  @override
  void initState() {
    super.initState();
    selectedColumnIds = allColumns.map((c) => c.id).toSet(); // All selected by default
  }

  List<AlertModel> get filteredAlerts {
    final state = context.read<DashboardAlertCubit>().state;
    return state.alerts;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardAlertCubit, DashboardAlertState>(
      builder: (context, state) {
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
              // Header Row
              Row(
                children: [
                  Text(StringKeys.alertsListText, style: AppStyles.subHeading()),
                  const Spacer(),
                  SizedBox(
                    width: 300,
                    child: EliosSearchField(
                      controller: searchController,
                      onChanged: (value) {
                        context.read<DashboardAlertCubit>().search(value);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  // ───── COLUMN SELECTOR ─────
                         ColumnSelector(
  columns: allColumns.map((c) => ColumnItem(id: c.id, title: c.titleKey)).toList(),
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
                  // PopupMenuButton<String>(
                  //   color: AppColors.white,
                  //   icon: const Icon(Icons.view_column, color: AppColors.primary),
                  //   tooltip: "Select Columns",
                  //   offset: const Offset(0, 50),
                  //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  //   itemBuilder: (context) => allColumns.map((col) {
                  //     return PopupMenuItem(
                  //       value: col.id,
                  //       height: 40,
                  //       child: Row(
                  //         children: [
                  //           Checkbox(
                  //             value: selectedColumnIds.contains(col.id),
                  //             onChanged: null,
                  //           ),
                  //           const SizedBox(width: 8),
                  //           Expanded(
                  //             child: Text(
                  //               col.titleKey,
                  //               style: const TextStyle(fontSize: 14),
                  //               overflow: TextOverflow.ellipsis,
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     );
                  //   }).toList(),
                  //   onSelected: (value) {
                  //     setState(() {
                  //       if (selectedColumnIds.contains(value)) {
                  //         selectedColumnIds.remove(value);
                  //       } else {
                  //         selectedColumnIds.add(value);
                  //       }
                  //     });
                  //   },
                  // ),
                ],
              ),
              const SizedBox(height: 12),

              // Table
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: filteredAlerts.isEmpty && state.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : filteredAlerts.isEmpty
                              ? Center(
                                  child: NoDataWidget(showRefresh: false),
                                )
                              : ListingTable(
                                  scrollController: context.read<DashboardAlertCubit>().scrollController,
                                  headerColor: const Color(0xffFAFAFA),
                                  // ───── DYNAMIC COLUMNS ─────
                                  columns: allColumns
                                      .where((col) => selectedColumnIds.contains(col.id))
                                      .map((col) => ListingColumn(
                                            title: Text(col.titleKey, style: headingStyle),
                                          ))
                                      .toList(),
                                  // ───── DYNAMIC ROWS ─────
                                  rows: filteredAlerts.map((alert) {
                                    List<ListingCell> cells = [];

                                    for (var col in allColumns) {
                                      if (!selectedColumnIds.contains(col.id)) continue;

                                      switch (col.id) {
                                        case 'time':
                                          cells.add(ListingCell(
                                            child: Text(alert.time, style: cellStyle),
                                          ));
                                          break;
                                        case 'sn':
                                          cells.add(ListingCell(
                                            child: Text(alert.goodsID, style: cellStyle),
                                          ));
                                          break;
                                        case 'deviceType':
                                          cells.add(ListingCell(
                                            child: Text(alert.modelName, style: cellStyle),
                                          ));
                                          break;
                                        case 'plantName':
                                          cells.add(ListingCell(
                                            child: Text(alert.plantName ?? 'N/A', style: cellStyle),
                                          ));
                                          break;
                                        case 'userName':
                                          cells.add(ListingCell(
                                            child: Row(
                                              children: [
                                                CircleAvatar(
                                                  radius: 14,
                                                  backgroundImage: AssetImage(AppImages.dummyUser),
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    alert.memberID,
                                                    style: cellStyle,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ));
                                          break;
                                        case 'alarmDetails':
                                          cells.add(ListingCell(
                                            child: Text(alert.errorCode, style: cellStyle),
                                          ));
                                          break;
                                        case 'status':
                                          cells.add(ListingCell(
                                            child: EliosStatusChip(
                                              title: alert.status,
                                              color: alert.status.toLowerCase() == 'active'
                                                  ? Colors.red
                                                  : Colors.green,
                                            ),
                                          ));
                                          break;
                                        case 'actions':
                                          cells.add(ListingCell(
                                            child: FittedBox(
                                              child: CustomButton(
                                                onTap: () {
                                                  AppNavigation.pushNamed(RouteName.alertDetail);
                                                },
                                                title: StringKeys.viewText,
                                                borderRadius: 8,
                                                backgroundColor: const Color(0xffEF7B00).withOpacity(0.15),
                                                textColor: AppColors.primary,
                                                trailing: EliosPngAsset(image: AppImages.arrowRight, height: 12),
                                              ),
                                            ),
                                          ));
                                          break;
                                      }
                                    }

                                    return ListingRow(
                                      onTap: () {
                                        AppNavigation.pushNamed(RouteName.alertDetail);
                                      },
                                      cells: cells,
                                    );
                                  }).toList(),
                                ),
                    ),
                    // Pagination loading indicator
                    if (state.isLoading && filteredAlerts.isNotEmpty)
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
                                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Loading more alerts...',
                              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    // Show "All alerts loaded"
                    if (state.hasReachedMax && filteredAlerts.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'All alerts loaded',
                          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                        ),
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

// Reusable styles
final TextStyle headingStyle = AppStyles.body2();
final TextStyle cellStyle = AppStyles.body3();

// Alias for backward compatibility
class AlertTable extends AlertsTable {
  const AlertTable({super.key});
}