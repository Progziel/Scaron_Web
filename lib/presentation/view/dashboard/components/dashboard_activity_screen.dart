import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/date_helpers.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_state.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_cubit.dart';
import 'package:elios_app/presentation/logic/home/side_panel/side_panel_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../core/widgets/listing_table/listing_table.dart';
import '../../../../core/widgets/overlays/column_selector.dart';
import '../../../../core/widgets/pagination_widget.dart';
import '../../../../navigation/route_name.dart';
import '../../../../core/widgets/shimmer/table_shimmer.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Table Column Model
// ─────────────────────────────────────────────────────────────────────────────
class TableColumn {
  final String id;
  final String titleKey;
  final double? fixedWidth;

  TableColumn({required this.id, required this.titleKey, this.fixedWidth});
}

class DashboardActivityScreen extends StatefulWidget {
  final bool showViewBn;
  final bool showFilters;
  const DashboardActivityScreen(
      {super.key, required this.showViewBn, this.showFilters = false});

  @override
  State<DashboardActivityScreen> createState() =>
      _DashboardActivityScreenState();
}

class _DashboardActivityScreenState extends State<DashboardActivityScreen> {
  late final TextEditingController _searchController;
  DateTime? _selectedDate;
  String? _selectedRole;

  // ───── Column Selector State ─────
  late Set<String> selectedColumnIds;

  // ───── All Table Columns ─────
  final List<TableColumn> allColumns = [
    TableColumn(id: 'user', titleKey: StringKeys.userName, fixedWidth: 200),
    TableColumn(id: 'role', titleKey: StringKeys.roles),
    TableColumn(id: 'action', titleKey: StringKeys.actions),
    TableColumn(id: 'timestamp', titleKey: StringKeys.timeStampText),
  ];

  static const List<_RoleOption> _roleOptions = [
    _RoleOption(label: StringKeys.allRoles, value: ''),
    _RoleOption(label: StringKeys.admin, value: StringKeys.admin),
    _RoleOption(
      label: StringKeys.subAdmin,
      value: StringKeys.subAdmin,
    ),
    _RoleOption(label: StringKeys.installer, value: StringKeys.installer),
    _RoleOption(label: StringKeys.distributor, value: StringKeys.distributor),
    _RoleOption(label: StringKeys.endUserText, value: StringKeys.endUserText),
  ];

  @override
  void initState() {
    super.initState();
    final state = context.read<ActivityLogCubit>().state;
    _searchController = TextEditingController(text: state.searchQuery);
    if (state.dateFilter.isNotEmpty) {
      _selectedDate = DateTime.tryParse(state.dateFilter);
    }
    _selectedRole = state.logsFilters != null
        ? state.logsFilters!['role'] as String?
        : null;

    // Initialize column selection
    selectedColumnIds = allColumns.map((c) => c.id).toSet();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(2020),
      lastDate: now.add(const Duration(days: 365 * 2)),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
      final formatted = DateHelpers.formatDate(picked);
      context.read<ActivityLogCubit>().filterByDate(formatted);
    }
  }

  void _handleRoleSelection(_RoleOption option) {
    final cubit = context.read<ActivityLogCubit>();
    final newValue =
        (option.value == null || option.value!.isEmpty) ? null : option.value;

    setState(() {
      _selectedRole = newValue;
    });

    cubit.filterByRole(newValue);
  }

  void _clearRoleFilter() {
    final cubit = context.read<ActivityLogCubit>();
    if (_selectedRole != null ||
        (cubit.state.logsFilters?.containsKey('role') ?? false)) {
      setState(() {
        _selectedRole = null;
      });
      cubit.filterByRole(null);
    }
  }

  void _clearDateFilter() {
    if (_selectedDate == null) return;
    setState(() {
      _selectedDate = null;
    });
    context.read<ActivityLogCubit>().filterByDate('');
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityLogCubit, ActivityLogState>(
      builder: (context, state) {
        if (_searchController.text != state.searchQuery) {
          _searchController.value = _searchController.value.copyWith(
            text: state.searchQuery,
            selection:
                TextSelection.collapsed(offset: state.searchQuery.length),
          );
        }

        final cachedLogs = state.logsPaginate.getCachedData();
        final hasNoData = cachedLogs.isEmpty;

        if (!state.isLoading || hasNoData) {
          final blocDate = state.dateFilter.isNotEmpty
              ? DateTime.tryParse(state.dateFilter)
              : null;
          if ((blocDate?.millisecondsSinceEpoch ?? 0) !=
              (_selectedDate?.millisecondsSinceEpoch ?? 0)) {
            _selectedDate = blocDate;
          }
          final blocRole = state.logsFilters != null
              ? state.logsFilters!['role'] as String?
              : null;
          if (blocRole != _selectedRole) {
            _selectedRole = blocRole;
          }
        }

        final width = MediaQuery.sizeOf(context).width;
        final searchWidth = width >= 1440
            ? 320.0
            : width >= 1280
                ? 280.0
                : 240.0;

        final isInitialLoad = state.isLoading && cachedLogs.isEmpty;

        Widget tableContent() {
          if (isInitialLoad) {
            return const TableShimmer(rowCount: 5, columnCount: 4);
          }

          if (state.errorMessage != null) {
            return NoDataWidget(
              onTap: () => context.read<ActivityLogCubit>().refresh(),
            );
          }

          if (cachedLogs.isEmpty) {
            return const Center(child: Text('No activity logs found'));
          }

          // ───── DYNAMIC COLUMNS ─────
          final columns = allColumns
              .where((col) => selectedColumnIds.contains(col.id))
              .map((col) => ListingColumn(
                    title: TableTitleWidget(title: col.titleKey),
                    fixedWidth: col.fixedWidth,
                  ))
              .toList();

          // ───── DYNAMIC ROWS ─────
          final rows = cachedLogs.map((log) {
            List<ListingCell> cells = [];

            for (var col in allColumns) {
              if (!selectedColumnIds.contains(col.id)) continue;

              switch (col.id) {
                case 'user':
                  cells.add(ListingCell(
                      child:
                          _userCell(log.fullName ?? '', log.imageUrl ?? '')));
                  break;
                case 'role':
                  cells.add(ListingCell(
                      child: TableSubTitleWidget(subTitle: log.role ?? '')));
                  break;
                case 'action':
                  cells.add(ListingCell(
                    child: TableSubTitleWidget(
                      subTitle: log.action ?? '',
                      textAlign: TextAlign.center,
                    ),
                  ));
                  break;
                case 'timestamp':
                  cells.add(ListingCell(
                    child: TableSubTitleWidget(
                      subTitle: log.createdAt != null
                          ? DateHelpers.formatDate(
                              log.createdAt ?? DateTime.now())
                          : '',
                    ),
                  ));
                  break;
              }
            }

            return ListingRow(cells: cells);
          }).toList();

          final listing = ListingTable(
            headerColor: const Color(0xffFAFAFA),
            columns: columns,
            rows: rows,
          );

          if (!state.isLoading) {
            return listing;
          }

          return Stack(
            children: [
              listing,
              const Positioned.fill(
                child: IgnorePointer(
                  child: ColoredBox(
                    color: Colors.white54,
                    child: Center(
                      child: SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    widget.showFilters
                        ? 'Users Logs'
                        : StringKeys.activityLogText,
                    style: AppStyles.subHeading(),
                  ),
                  if (widget.showFilters) ...[
                    const SizedBox(width: 16),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          alignment: WrapAlignment.end,
                          children: [
                            SizedBox(
                              width: searchWidth,
                              child: EliosSearchField(
                                controller: _searchController,
                                onChanged: (value) {
                                  if (value != state.searchQuery) {
                                    context
                                        .read<ActivityLogCubit>()
                                        .search(value);
                                  }
                                },
                              ),
                            ),
                            SizedBox(width: 200, child: _buildRoleDropdown()),
                            _DateChip(
                              selectedDate: _selectedDate,
                              onTap: _pickDate,
                              onClear: _clearDateFilter,
                            ),
                            // ───── COLUMN SELECTOR ─────
                            ColumnSelector(
                              columns: allColumns
                                  .map((c) =>
                                      ColumnItem(id: c.id, title: c.titleKey))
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
                      ),
                    ),
                  ] else
                    const Spacer(),
                  if (widget.showViewBn == true) ...[
                    const SizedBox(width: 12),
                    TextButton(
                      onPressed: () {
                        context.read<SidePanelCubit>().setSelectedIndex(
                              6,
                              context,
                              RouteName.activityLogs,
                            );
                      },
                      child: Row(
                        children: [
                          const Text(
                            StringKeys.viewAll,
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          EliosPngAsset(image: AppImages.arrowTo),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),
              Expanded(child: tableContent()),
              if (state.logsPaginate.totalPages > 1)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: PaginationWidget(
                    currentPage: state.logsPaginate.currentPage,
                    totalPages: state.logsPaginate.totalPages > 0
                        ? state.logsPaginate.totalPages
                        : 1,
                    totalItems: state.logsPaginate.totalCount,
                    itemsPerPage: state.logsPaginate.pageSize,
                    onPageChanged: (page) =>
                        context.read<ActivityLogCubit>().goToPage(page),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _userCell(String name, String avatarPath) {
    return TableSubTitleWidget(
      subTitle: name,
      maxLines: 2,
    );
  }

  Widget _buildRoleDropdown() {
    final hasSelection = _selectedRole != null && _selectedRole!.isNotEmpty;
    final selectedOption = hasSelection
        ? _roleOptions.firstWhere(
            (option) => option.value == _selectedRole,
            orElse: () => _roleOptions.first,
          )
        : _roleOptions.first;

    return EliosDropdown<_RoleOption>(
      items: _roleOptions,
      selectedItem: hasSelection ? selectedOption : _roleOptions.first,
      hintText: StringKeys.userRole,
      onItemSelected: (option) {
        if (option == null) {
          _clearRoleFilter();
        } else {
          _handleRoleSelection(option);
        }
      },
      getLabel: (option) => option.label,
    );
  }
}

class _DateChip extends StatelessWidget {
  final DateTime? selectedDate;
  final VoidCallback onTap;
  final VoidCallback onClear;

  const _DateChip({
    required this.selectedDate,
    required this.onTap,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final hasSelection = selectedDate != null;
    final label = hasSelection
        ? DateHelpers.formatDate(selectedDate!, format: StringKeys.dateTimeFormat )
        : StringKeys.selectDate;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: hasSelection
                  ? AppColors.primary.withOpacity(0.5)
                  : Colors.grey.withOpacity(0.3),
              width: hasSelection ? 1.3 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.calendar_today_outlined,
                color: hasSelection ? AppColors.primary : Colors.grey[500],
                size: 18,
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: AppStyles.body1(
                  fontSize: 14,
                  color: hasSelection
                      ? AppColors.themeTextDark
                      : Colors.grey[500]!,
                  fontWeight: hasSelection ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
              if (hasSelection) ...[
                const SizedBox(width: 12),
                InkWell(
                  onTap: onClear,
                  child: const Icon(Icons.close, size: 16, color: Colors.grey),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleOption {
  final String label;
  final String? value;
  const _RoleOption({required this.label, required this.value});
}
