import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/widgets/elios_dropdown.dart';
import '../../../../core/widgets/elios_search_field.dart';
import '../../../../core/widgets/overlays/elios_date_picker.dart';
import '../../../../core/widgets/pagination_widget.dart';
import '../../../logic/activity_log_cubit/activity_cubit.dart';
import '../../../logic/activity_log_cubit/activity_state.dart';
import 'package:elios_app/core/widgets/shimmer/table_shimmer.dart';

class ActivityLogTable extends StatelessWidget {
  final bool showFilters;
  const ActivityLogTable({super.key, this.showFilters = true});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityLogCubit, ActivityLogState>(
      builder: (context, state) {
        // Loading state with no cache
        if (state.isLoading && state.logsPaginate.getCachedData().isEmpty) {
          return const TableShimmer(
            rowCount: 5,
            columnCount: 4,
            height: 400,
          );
        }

        // Error state
        if (state.errorMessage != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
                const SizedBox(height: 16),
                Text(
                  state.errorMessage!,
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.red[600],
                      fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => context.read<ActivityLogCubit>().retry(),
                  icon: const Icon(Icons.refresh),
                  label: Text(StringKeys.retry),
                ),
              ],
            ),
          );
        }

        final logs = state.logsPaginate.getCachedData();

        // Empty state
        if (logs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.history, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                const Text(
                  StringKeys.noLogFound,
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Text(
                  "${StringKeys.total}: ${state.logsPaginate.totalCount} | ${StringKeys.page}: ${state.logsPaginate.currentPage}/${state.logsPaginate.totalPages}",
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => context.read<ActivityLogCubit>().refresh(),
                  icon: const Icon(Icons.refresh),
                  label: const Text(StringKeys.refresh),
                ),
              ],
            ),
          );
        }

        // Main table view
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.3)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showFilters)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      if (logs.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.all(8),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: logs.any((log) =>
                                    log.userId?.startsWith('mock_user') == true)
                                ? Colors.orange[50]
                                : Colors.blue[50],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                logs.any((log) =>
                                        log.userId?.startsWith('mock_user') ==
                                        true)
                                    ? Icons.warning
                                    : Icons.info,
                                size: 16,
                                color: logs.any((log) =>
                                        log.userId?.startsWith('mock_user') ==
                                        true)
                                    ? Colors.orange[600]
                                    : Colors.blue[600],
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  logs.any((log) =>
                                          log.userId?.startsWith('mock_user') ==
                                          true)
                                      ? 'Showing mock data (${logs.length} logs) - API not available'
                                      : 'Showing ${logs.length} of ${state.logsPaginate.totalCount} logs (Page ${state.logsPaginate.currentPage}/${state.logsPaginate.totalPages})',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: logs.any((log) =>
                                            log.userId
                                                ?.startsWith('mock_user') ==
                                            true)
                                        ? Colors.orange[600]
                                        : Colors.blue[600],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      Row(
                        children: [
                          Expanded(
                            child: EliosSearchField(
                              onChanged: (value) => context
                                  .read<ActivityLogCubit>()
                                  .search(value),
                            ),
                          ),
                          const SizedBox(width: 16),
                          EliosDropdown<String>(
                            items: const [
                              StringKeys.all,
                              StringKeys.login,
                              StringKeys.logout,
                              StringKeys.errorText
                            ],
                            onItemSelected: (value) {
                              if (value == StringKeys.all) {
                                context
                                    .read<ActivityLogCubit>()
                                    .resetLogFilters();
                              } else {
                                context
                                    .read<ActivityLogCubit>()
                                    .applyLogFilters(
                                        {StringKeys.actions: value});
                              }
                            },
                            getLabel: (item) => item,
                          ),
                          const SizedBox(width: 16),
                          EliosDateRangePicker(
                            onDateRangeSelected: (start, end) {
                              final dateFilter =
                                  '${start.toIso8601String().split('T')[0]},${end.toIso8601String().split('T')[0]}';
                              context
                                  .read<ActivityLogCubit>()
                                  .filterByDate(dateFilter);
                            },
                          ),
                          const SizedBox(width: 16),
                          IconButton(
                            onPressed: () =>
                                context.read<ActivityLogCubit>().refresh(),
                            icon: const Icon(Icons.refresh),
                            tooltip: StringKeys.refresh,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columnSpacing: 20,
                    horizontalMargin: 12,
                    columns: const [
                      DataColumn(
                        label: Text(StringKeys.sntext,
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      DataColumn(
                        label: Text(StringKeys.userNameText,
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      DataColumn(
                        label: Text(StringKeys.activityLogText,
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      DataColumn(
                        label: Text(StringKeys.time,
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                    rows: logs.asMap().entries.map((entry) {
                      final index = entry.key;
                      final log = entry.value;
                      final currentPage = state.logsPaginate.currentPage;
                      final itemsPerPage = state.logsPaginate.pageSize ?? 10;
                      final sn = ((currentPage - 1) * itemsPerPage) + index + 1;

                      // Build cells defensively so their count always matches columns (4)
                      List<DataCell> cells = [
                        DataCell(
                            Text("$sn", style: const TextStyle(fontSize: 12))),
                        DataCell(Text(log.fullName ?? StringKeys.unKnown,
                            style: const TextStyle(fontSize: 12))),
                        DataCell(Text(log.action ?? StringKeys.unKnown,
                            style: const TextStyle(fontSize: 12))),
                        DataCell(Text(
                          log.createdAt != null
                              ? DateFormat(StringKeys.dateTimeFormat)
                                  .format(log.createdAt!)
                              : StringKeys.unKnown,
                          style: const TextStyle(fontSize: 12),
                        )),
                      ];

                      // Ensure exact column count to avoid DataTable assertion
                      const int expectedColumns = 4;
                      if (cells.length < expectedColumns) {
                        while (cells.length < expectedColumns) {
                          cells.add(const DataCell(Text('')));
                        }
                      } else if (cells.length > expectedColumns) {
                        cells = cells.sublist(0, expectedColumns);
                      }

                      return DataRow(cells: cells);
                    }).toList(),
                  ),
                ),
              ),
              if (state.logsPaginate.totalPages > 1)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  child: PaginationWidget(
                    currentPage: state.logsPaginate.currentPage,
                    totalPages: state.logsPaginate.totalPages > 0
                        ? state.logsPaginate.totalPages
                        : 1,
                    totalItems: state.logsPaginate.totalCount,
                    itemsPerPage: state.logsPaginate.pageSize,
                    onPageChanged: (page) {
                      context.read<ActivityLogCubit>().goToPage(page);
                    },
                  ),
                ),
              if (state.isPaginationLoading)
                const Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: CircularProgressIndicator(),
                ),
            ],
          ),
        );
      },
    );
  }
}
