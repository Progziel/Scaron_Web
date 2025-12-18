import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/styles/app_styles.dart';
import '../../../../../core/widgets/app_indicator.dart';
import '../../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../../core/widgets/listing_table/listing_table.dart';
import '../../../../../core/widgets/overlays/column_selector.dart';
import '../../../../logic/reporting/reportingcubit.dart';
import '../../../../logic/reporting/reportingstate.dart';
import '../../widgets/pagination_loader_widget.dart';
import '../header_filters.dart';

class TableColumn {
  final String id;
  final String titleKey;
  final double? fixedWidth;

  TableColumn({required this.id, required this.titleKey, this.fixedWidth});
}

class DailyReportTable extends StatefulWidget {
  final List<Map<String, dynamic>> data;

  const DailyReportTable({
    super.key,
    required this.data,
  });

  @override
  State<DailyReportTable> createState() => _DailyReportTableState();
}

class _DailyReportTableState extends State<DailyReportTable> {
  // ───── Column Selector State ─────
  late Set<String> selectedColumnIds;

  // ───── All Table Columns ─────
  final List<TableColumn> allColumns = [
    TableColumn(id: 'inTime', titleKey: StringKeys.inTime),
    TableColumn(id: 'production', titleKey: StringKeys.production),
    TableColumn(id: 'powerGrid', titleKey: StringKeys.powerGrid),
    TableColumn(id: 'powerBattery', titleKey: StringKeys.powerBattery),
    TableColumn(id: 'epsload', titleKey: StringKeys.epsLoad),
    TableColumn(id: 'couple', titleKey: StringKeys.coupleText),
    TableColumn(id: 'consumedDirectly', titleKey: StringKeys.consumedDirectly),
    TableColumn(id: 'consumption', titleKey: StringKeys.consumption),
    TableColumn(id: 'soc', titleKey: StringKeys.soc),
    TableColumn(id: 'sn', titleKey: StringKeys.sntext),
  ];

  @override
  void initState() {
    super.initState();
    selectedColumnIds =
        allColumns.map((c) => c.id).toSet(); // All selected by default
  }

  String _formatNumber(double value) {
    if (value == 0) return '0';
    return value.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportingCubit, ReportingState>(
      builder: (context, state) {
        final cubit = context.read<ReportingCubit>();
        final deviceReports = state.deviceReports;

        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: ReportingHeaderFilters(state: state, cubit: cubit),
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
                  // PopupMenuButton<String>(
                  //   color: AppColors.white,
                  //   icon: const Icon(Icons.view_column, color: Colors.blue),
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
              const SizedBox(height: 16),
              Expanded(
                child: state.isLoadingDeviceReports
                    ? const Center(child: AppIndicator())
                    : (state.selectedSN == null || deviceReports.isEmpty)
                        ? Center(
                            child: Text(
                              state.selectedSN == null
                                  ? StringKeys.selectDeviceSn
                                  : StringKeys.noDataFound,
                              style: AppStyles.body(),
                            ),
                          )
                        : Column(
                            children: [
                              Expanded(
                                child: ListingTable(
                                  scrollController: cubit.scrollController,
                                  headerColor: const Color(0xffFAFAFA),
                                  // ───── DYNAMIC COLUMNS ─────
                                  columns: allColumns
                                      .where((col) =>
                                          selectedColumnIds.contains(col.id))
                                      .map((col) => ListingColumn(
                                            title: _title(title: col.titleKey),
                                          ))
                                      .toList(),
                                  // ───── DYNAMIC ROWS ─────
                                  rows: deviceReports.map((report) {
                                    List<ListingCell> cells = [];

                                    for (var col in allColumns) {
                                      if (!selectedColumnIds.contains(col.id))
                                        continue;

                                      switch (col.id) {
                                        case 'inTime':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: report.inTime ??
                                                    report.periodLabel),
                                          ));
                                          break;
                                        case 'production':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: _formatNumber(
                                                    report.production)),
                                          ));
                                          break;
                                        case 'powerGrid':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: _formatNumber(
                                                    report.powerGrid)),
                                          ));
                                          break;
                                        case 'powerBattery':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: _formatNumber(
                                                    report.powerBattery)),
                                          ));
                                          break;
                                        case 'epsload':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: _formatNumber(
                                                    report.epsload)),
                                          ));
                                          break;
                                        case 'couple':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: _formatNumber(
                                                    report.couple)),
                                          ));
                                          break;
                                        case 'consumedDirectly':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: _formatNumber(
                                                    report.consumedDirectly)),
                                          ));
                                          break;
                                        case 'consumption':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: _formatNumber(
                                                    report.consumption)),
                                          ));
                                          break;
                                        case 'soc':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: report.soc
                                                    .toStringAsFixed(0)),
                                          ));
                                          break;
                                        case 'sn':
                                          cells.add(ListingCell(
                                            child: _subTitle(
                                                subTitle: report.sn ?? '-'),
                                          ));
                                          break;
                                      }
                                    }

                                    return ListingRow(cells: cells);
                                  }).toList(),
                                ),
                              ),
                              if (state.isPaginationLoading)
                                const PaginationReportLoaderWidget(),
                              if (state.hasReachedMax &&
                                  deviceReports.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Text(
                                    '${StringKeys.allReportLoaded} (${deviceReports.length} ${StringKeys.total})',
                                    style: AppStyles.body(),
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

  Text _title({required String title}) => Text(
        title,
        style: AppStyles.body2(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );

  Text _subTitle({required String subTitle}) => Text(
        subTitle,
        style: AppStyles.body3(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
}
