import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/media_widgets/show_image_widget.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/core/widgets/overlays/crud_pop_up_menu.dart';
import 'package:elios_app/data/models/user_model/sub_admin_model.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/logic/users_management/user_management_cubit.dart';
import 'package:elios_app/presentation/logic/users_management/user_management_state.dart';
import 'package:elios_app/data/enums/user_enums.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/plant_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import '../../../../core/styles/app_images.dart';
import '../../../../core/widgets/filter_widget.dart';
import '../../../../core/widgets/image_shell_component.dart';
import '../../../../core/widgets/overlays/column_selector.dart';
import '../../../../core/widgets/overlays/elios_alert_dialog.dart';
import '../../../../core/widgets/shimmer/table_shimmer.dart';
import '../../../../core/widgets/table_title_widget.dart';
import '../../../../data/enums/filter_enums.dart';
import '../../../../initializer.dart';
import '../../../../core/widgets/elios_dropdown.dart';
import '../../../../core/widgets/pagination_widget.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Table Column Model
// ─────────────────────────────────────────────────────────────────────────────
class TableColumn {
  final String id;
  final String titleKey;
  final double? fixedWidth;

  TableColumn({required this.id, required this.titleKey, this.fixedWidth});
}

enum UserStatus { total, online, offline, faults }

class UserList extends StatefulWidget {
  const UserList({super.key});

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  UserStatus selectedStatus = UserStatus.total;
  TextEditingController searchController = TextEditingController();
  List<SubAdminModel> selectedSubAdmins = [];

  // ───── Column Selector State ─────
  late Set<String> selectedColumnIds;

  // ───── All Table Columns ─────
  final List<TableColumn> allColumns = [
    TableColumn(id: 'sn', titleKey: StringKeys.sNo, fixedWidth: 40),
    TableColumn(id: 'name', titleKey: StringKeys.userName),
    TableColumn(id: 'email', titleKey: StringKeys.email),
    TableColumn(id: 'role', titleKey: StringKeys.roles),
    TableColumn(id: 'assignUnder', titleKey: StringKeys.assignUnder),
    TableColumn(id: 'status', titleKey: StringKeys.status),
    TableColumn(id: 'actions', titleKey: StringKeys.actions),
  ];

  @override
  void initState() {
    super.initState();
    selectedColumnIds =
        allColumns.map((c) => c.id).toSet(); // All selected by default
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void onSubAdminsChanged(List<SubAdminModel> updatedSubAdmins) {
    setState(() {
      selectedSubAdmins =
          updatedSubAdmins.where((sa) => sa.isSelected).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserManagementCubit, UserManagementState>(
      builder: (context, state) {
        final userMgmtCubit = context.read<UserManagementCubit>();
        final visibleRoles =
            userMgmtCubit.getVisibleRoles(localStorage.getUser()?.role);
        List<String> roleItems = visibleRoles.map((e) {
          switch (e) {
            case UserFilterRole.subAdmin:
              return 'Sub Admin';
            case UserFilterRole.distributor:
              return 'Distributor';
            case UserFilterRole.installer:
              return 'Installer';
            case UserFilterRole.endUser:
              return 'Customer';
            case UserFilterRole.all:
              return 'All';
          }
        }).toList();

        String selectedRoleLabel = 'All';
        switch (state.selectedRole) {
          case UserFilterRole.subAdmin:
            selectedRoleLabel = 'Sub Admin';
            break;
          case UserFilterRole.distributor:
            selectedRoleLabel = 'Distributor';
            break;
          case UserFilterRole.installer:
            selectedRoleLabel = 'Installer';
            break;
          case UserFilterRole.endUser:
            selectedRoleLabel = 'Customer';
            break;
          case UserFilterRole.all:
            selectedRoleLabel = 'All';
            break;
        }

        if (roleItems.isNotEmpty && !roleItems.contains(selectedRoleLabel)) {
          selectedRoleLabel = roleItems.first;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final fallbackRole = visibleRoles.first;
            userMgmtCubit.filterByStatus(fallbackRole);
          });
        }

        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Text('Users List', style: AppStyles.subHeading()),
                    const SizedBox(width: 20),
                    // Role Dropdown
                    SizedBox(
                      width: 180,
                      child: EliosDropdown<String>(
                        items: roleItems,
                        selectedItem: selectedRoleLabel,
                        height: 45,
                        hintText: StringKeys.selectRole,
                        getLabel: (s) => s,
                        onItemSelected: (value) {
                          if (value == null) return;
                          switch (value) {
                            case 'All':
                              userMgmtCubit.filterByStatus(UserFilterRole.all);
                              break;
                            case 'Sub Admin':
                              userMgmtCubit
                                  .filterByStatus(UserFilterRole.subAdmin);
                              break;
                            case 'Distributor':
                              userMgmtCubit
                                  .filterByStatus(UserFilterRole.distributor);
                              break;
                            case 'Installer':
                              userMgmtCubit
                                  .filterByStatus(UserFilterRole.installer);
                              break;
                            case 'Customer':
                              userMgmtCubit
                                  .filterByStatus(UserFilterRole.endUser);
                              break;
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 250,
                      child: EliosSearchField(
                        controller: searchController,
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    if ((localStorage.getUser()?.allowUserCreation ?? false) &&
                        localStorage.getUser()?.role != UserRole.endUser) ...[
                      CustomButton(
                        height: 45,
                        width: 160,
                        title: StringKeys.addUserText,
                        backgroundColor: AppColors.primary,
                        borderRadius: 10,
                        onTap: () async {
                          AppNavigation.pushReplacementNamed(
                              RouteName.adduserpage);
                        },
                      ),
                      const SizedBox(width: 12),
                    ],
                    // Filter Icon
                    ImageShellComponent(
                      onTap: () {
                        showFilterDialog(
                          context: context,
                          filterType: FilterType.user,
                          onApply: (filters) {
                            context
                                .read<UserManagementCubit>()
                                .applyUserFilters(filters);
                          },
                          onReset: () {
                            context
                                .read<UserManagementCubit>()
                                .resetUserFilters();
                          },
                        );
                      },
                      image: AppImages.filter,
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
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Divider(
                  height: 1, color: Color.fromARGB(255, 193, 193, 193)),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<UserManagementCubit, UserManagementState>(
                  builder: (context, state) {
                    final cubit = context.read<UserManagementCubit>();
                    final allUsers = state.users.getCachedData();
                    var filtered = allUsers.where((u) {
                      final query = searchController.text.toLowerCase();
                      return (u.fullName ?? '').toLowerCase().contains(query) ||
                          (u.email ?? '').toLowerCase().contains(query) ||
                          (u.role ?? '').toLowerCase().contains(query);
                    }).toList();

                    if (state.isLoading) {
                      return const TableShimmer(
                          rowCount: 5, columnCount: 9, height: 400);
                    }

                    if (state.users.getCachedData().isEmpty) {
                      return Center(child: NoDataWidget(
                        onTap: () {
                          cubit.refresh();
                        },
                      ));
                    }

                    return Column(
                      children: [
                        Expanded(
                          child: ListingTable(
                            scrollController: cubit.scrollController,
                            headerColor: const Color(0xffFAFAFA),
                            // ───── DYNAMIC COLUMNS ─────
                            columns: allColumns
                                .where(
                                    (col) => selectedColumnIds.contains(col.id))
                                .map((col) => ListingColumn(
                                      fixedWidth: col.fixedWidth,
                                      title:
                                          TableTitleWidget(title: col.titleKey),
                                    ))
                                .toList(),
                            // ───── DYNAMIC ROWS ─────
                            rows: filtered.asMap().entries.map((entry) {
                              int index = entry.key;
                              final user = entry.value;
                              final currentPage = state.users.currentPage;
                              final itemsPerPage = 10;
                              final sn = ((currentPage - 1) * itemsPerPage) +
                                  index +
                                  1;

                              List<ListingCell> cells = [];

                              for (var col in allColumns) {
                                if (!selectedColumnIds.contains(col.id))
                                  continue;

                                switch (col.id) {
                                  case 'sn':
                                    cells.add(ListingCell(
                                      child:
                                          TableSubTitleWidget(subTitle: "$sn"),
                                    ));
                                    break;
                                  case 'name':
                                    cells.add(ListingCell(
                                      child: _userCell(user.fullName ?? '-',
                                          AppImages.dummyUser),
                                    ));
                                    break;
                                  case 'email':
                                    cells.add(ListingCell(
                                      child: TableSubTitleWidget(
                                          subTitle: user.email ?? '-'),
                                    ));
                                    break;
                                  case 'role':
                                    cells.add(ListingCell(
                                      child: TableSubTitleWidget(
                                          subTitle: user.role ?? '-'),
                                    ));
                                    break;
                                  case 'assignUnder':
                                    cells.add(ListingCell(
                                      child: TableSubTitleWidget(
                                          subTitle:
                                              user.parent?.fullName ?? 'N/A'),
                                    ));
                                    break;
                                  case 'status':
                                    cells.add(ListingCell(
                                      child: UserIndicator(
                                        status: user.isActive ?? false,
                                        statusText: user.isActive ?? false
                                            ? StringKeys.active
                                            : StringKeys.inActive,
                                      ),
                                    ));
                                    break;
                                  case 'actions':
                                    cells.add(ListingCell(
                                      child: CrudPopUpMenu(
                                        showDeleteBn: ((localStorage
                                                    .getUser()
                                                    ?.allowUserCreation ??
                                                false) &&
                                            localStorage.getUser()?.role !=
                                                UserRole.endUser),
                                        showEditBn: ((localStorage
                                                    .getUser()
                                                    ?.allowUserCreation ??
                                                false) &&
                                            localStorage.getUser()?.role !=
                                                UserRole.endUser),
                                        onView: () {
                                          final id = user.id ?? '';
                                          AppNavigation.goNamed(
                                            RouteName.userOverview,
                                            queryParameters: {
                                              'userId': id,
                                              'userRole': user.role ?? ''
                                            },
                                          );
                                        },
                                        onEdit: () {
                                          final id = user.id ?? '';
                                          AppNavigation.goNamed(
                                            RouteName.userEditTabView,
                                            queryParameters: {
                                              'userId': id,
                                              'userRole': user.role ?? ''
                                            },
                                          );
                                        },
                                        onDelete: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return EliosAlertDialog(
                                                asset: AppImages.bin,
                                                title:
                                                    StringKeys.deleteUserText,
                                                buttonText: StringKeys
                                                    .deleteUserContext,
                                                subTitle: StringKeys
                                                    .deletePlatntsubtitleText,
                                                onTap: () {
                                                  Navigator.pop(context);
                                                  userMgmtCubit.deleteUser(
                                                      user.id ?? '', context);
                                                },
                                              );
                                            },
                                          );
                                        },
                                      ),
                                    ));
                                    break;
                                }
                              }

                              return ListingRow(
                                  cells: cells,
                                  onTap: () {
                                    final id = user.id ?? '';
                                    AppNavigation.goNamed(
                                      RouteName.userOverview,
                                      queryParameters: {
                                        'userId': id,
                                        'userRole': user.role ?? ''
                                      },
                                    );
                                  });
                            }).toList(),
                          ),
                        ),
                        PaginationWidget(
                          currentPage: state.users.currentPage,
                          totalPages: state.users.totalPages > 0
                              ? state.users.totalPages
                              : 1,
                          totalItems: state.users.getCachedData().length,
                          itemsPerPage: 10,
                          onPageChanged: (page) {
                            cubit.goToPage(page);
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _userCell(String name, String avatarPath) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomCircularImage(isBorder: true, path: avatarPath),
        const SizedBox(width: 8),
        Expanded(child: TableSubTitleWidget(subTitle: name)),
      ],
    );
  }
}
