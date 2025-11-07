import 'package:collection/collection.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:shimmer/shimmer.dart';

import '../../styles/theme/app_color.dart';
import 'listing_column.dart';
import 'listing_row.dart';

class ListingTable extends StatelessWidget {
  const ListingTable({
    super.key,
    required this.rows,
    required this.columns,
    this.scrollController,
    this.rowHeight,
    this.isLoading = false,
    this.headerColor,
  });
  final double? rowHeight;
  final List<ListingRow> rows;
  final List<ListingColumn> columns;
  final bool isLoading;
  final ScrollController? scrollController;
  final Color? headerColor;

  @override
  Widget build(BuildContext context) {
    Widget table = Padding(
      padding: const EdgeInsets.all(8.0),
      child: DataTable2(
        scrollController: scrollController,
        dataRowHeight: rowHeight ?? 50,
        showBottomBorder: true,
        showCheckboxColumn: false,
        minWidth: context.isSmallerThanDesktop ? 1000 : null,
        border: TableBorder.all(width: 0, color: Colors.transparent),
        headingRowHeight: 50,
        headingRowColor:
            WidgetStateProperty.all(headerColor ?? Colors.transparent),
        columnSpacing: 23,
        headingTextStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        empty: const Center(child: Text('No Items to Display')),
        columns: columns
            .map(
              (column) => DataColumn2(
                fixedWidth: column.fixedWidth,
                size: column.size,
                label: Center(
                  child: column.title,
                ),
              ),
            )
            .toList(),
        rows: isLoading
            ? List.generate(5, (index) {
                return DataRow2(
                    specificRowHeight: 50,
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(color: AppColors.white)),
                    cells: List.generate(columns.length, (index) {
                      return DataCell(Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Container(
                            width: double.infinity,
                            height: double.infinity,
                            color: Colors.white,
                          ),
                        ),
                      ));
                    }));
              })
            : rows
                .mapIndexed(
                  (index, row) => DataRow2(
                    decoration: BoxDecoration(
                        color: row.color ?? Colors.transparent,
                        border: Border.all(
                            color: Colors.grey.withValues(alpha: 0.05))),
                    onSelectChanged: (selected) {},
                    onTap: row.onTap,
                    onSecondaryTap: () {},
                    cells: row.cells
                        .map(
                          (cell) => DataCell(
                            Align(
                              alignment: cell.alignment,
                              child: cell.child,
                            ),
                            showEditIcon: cell.showEditIcon,
                          ),
                        )
                        .toList(),
                  ),
                )
                .toList(),
      ),
    );
    
    // Wrap with NotificationListener to catch scroll events as backup
    if (scrollController != null) {
      return NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification notification) {
          if (notification is ScrollUpdateNotification) {
            final metrics = notification.metrics;
            if (metrics.pixels >= metrics.maxScrollExtent - 300) {
              // Scroll position is near bottom - the scrollController listener will handle it
            }
          }
          return false;
        },
        child: table,
      );
    }
    
    return table;
  }
}
