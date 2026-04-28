import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import '../../../../core/widgets/overlays/column_selector.dart';
import '../../../../data/app_data/user_roles.dart';
import '../../../../navigation/app_navigation.dart';
import '../../../../navigation/route_name.dart';
import '../../../logic/users_management/user_overview/user_overview_cubit.dart';
import '../../../logic/users_management/user_overview/user_overview_state.dart';
import 'package:elios_app/data/enums/plant_enums.dart';
import 'package:elios_app/presentation/view/user_management/components/user_overview_kpi_box.dart';
import 'package:elios_app/presentation/view/user_management/components/user_overview_status_chip.dart';
import 'user_devices_screen.dart';

enum UserOverviewTab { users, plants, devices }

class UserOverviewScreen extends StatefulWidget {
  final String userId;
  final String userRole;
  const UserOverviewScreen(
      {super.key, required this.userId, required this.userRole});

  @override
  State<UserOverviewScreen> createState() => _UserOverviewScreenState();
}

class _UserOverviewScreenState extends State<UserOverviewScreen> {
  UserOverviewTab section = UserOverviewTab.users;
  PlantStatus plantStatus = PlantStatus.all;
  String userRoleFilter = 'All';

  // ───── COLUMN SELECTION STATE (per tab) ─────
  late Set<String> userSelectedColumns;
  late Set<String> plantSelectedColumns;

  // Column definitions
  final List<ColumnItem> userColumns = [
    ColumnItem(id: 'sno', title: StringKeys.sNo),
    ColumnItem(id: 'name', title: StringKeys.userName),
    ColumnItem(id: 'email', title: StringKeys.email),
    ColumnItem(id: 'role', title: StringKeys.roles),
  ];

  final List<ColumnItem> plantColumns = [
    ColumnItem(id: 'sno', title: StringKeys.sNo),
    ColumnItem(id: 'name', title: StringKeys.plantName),
    ColumnItem(id: 'location', title: StringKeys.location),
    ColumnItem(id: 'capacity', title: StringKeys.capacity),
  ];

  @override
  void initState() {
    super.initState();
    userSelectedColumns = userColumns.map((c) => c.id).toSet();
    plantSelectedColumns = plantColumns.map((c) => c.id).toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (_) => UserOverviewCubit(userId: widget.userId),
        child: BlocBuilder<UserOverviewCubit, UserOverviewState>(
          builder: (context, state) {
            return Column(
              children: [
                const SizedBox(height: 4),
                _buildKpiSection(state),
                const SizedBox(height: 12),
                Expanded(child: _buildBody(state)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildKpiSection(UserOverviewState state) {
    return EliosCommonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(StringKeys.overView, style: AppStyles.heading2()),
          SpaceH20(),
          context.isMobile
              ? Column(
                  children: [
                    UserOverviewKpiBox(
                      title: 'Users',
                      value: state.users.length.toString(),
                      color: const Color(0xFF5C6BC0),
                      selected: section == UserOverviewTab.users,
                      icon: AppImages.avatar,
                      scale: 1.5,
                      onTap: () =>
                          setState(() => section = UserOverviewTab.users),
                    ),
                    const SizedBox(height: 12),
                    UserOverviewKpiBox(
                      title: 'Plants',
                      value: state.plants.totalCount.toString(),
                      color: AppColors.primary,
                      selected: section == UserOverviewTab.plants,
                      icon: AppImages.plantIcon,
                      scale: 1.5,
                      onTap: () => setState(() {
                        section = UserOverviewTab.plants;
                        plantStatus = PlantStatus.all;
                      }),
                    ),
                    const SizedBox(height: 12),
                    UserOverviewKpiBox(
                      title: 'Devices',
                      value: state.devices.length.toString(),
                      color: const Color(0xFFFFB74D),
                      selected: section == UserOverviewTab.devices,
                      icon: AppImages.battery,
                      scale: 1.5,
                      onTap: () =>
                          setState(() => section = UserOverviewTab.devices),
                    ),
                  ],
                )
              : Row(
                  spacing: 40,
                  children: [
                    Expanded(
                      child: UserOverviewKpiBox(
                        title: 'Users',
                        value: state.users.length.toString(),
                        color: const Color(0xFF5C6BC0),
                        selected: section == UserOverviewTab.users,
                        icon: AppImages.avatar,
                        scale: 1.5,
                        onTap: () =>
                            setState(() => section = UserOverviewTab.users),
                      ),
                    ),
                    Expanded(
                      child: UserOverviewKpiBox(
                        title: 'Plants',
                        value: state.plants.totalCount.toString(),
                        color: AppColors.primary,
                        selected: section == UserOverviewTab.plants,
                        icon: AppImages.plantIcon,
                        scale: 1.5,
                        onTap: () => setState(() {
                          section = UserOverviewTab.plants;
                          plantStatus = PlantStatus.all;
                        }),
                      ),
                    ),
                    Expanded(
                      child: UserOverviewKpiBox(
                        title: 'Devices',
                        value: state.devices.length.toString(),
                        color: const Color(0xFFFFB74D),
                        selected: section == UserOverviewTab.devices,
                        icon: AppImages.battery,
                        scale: 1.5,
                        onTap: () =>
                            setState(() => section = UserOverviewTab.devices),
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildBody(UserOverviewState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (section == UserOverviewTab.users) {
      final roleOptions = _getRolesForUser();
      final filteredUsers = state.users.where((u) {
        if (userRoleFilter == 'All') return true;
        final map = {
          'Sub Admin': 'SUBADMIN',
          'Distributor': 'DISTRIBUTOR',
          'Installer': 'INSTALLER',
          'Customer': 'CUSTOMER',
        };
        return (u.role ?? '').toUpperCase() == map[userRoleFilter];
      }).toList();

      return EliosCommonCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Dropdown + Column Selector
            Row(
              children: [
                const Spacer(),
                SizedBox(
                  width: 300,
                  child: EliosDropdown<String>(
                    items: roleOptions,
                    selectedItem: userRoleFilter,
                    getLabel: (s) => s,
                    onItemSelected: (v) =>
                        setState(() => userRoleFilter = v ?? 'All'),
                  ),
                ),
                const SizedBox(width: 12),
                ColumnSelector(
                  columns: userColumns,
                  selectedIds: userSelectedColumns,
                  onToggle: (id) =>
                      setState(() => _toggle(userSelectedColumns, id)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListingTable(
                headerColor: const Color(0xffFAFAFA),
                columns: userColumns
                    .where((c) => userSelectedColumns.contains(c.id))
                    .map((c) =>
                        ListingColumn(title: TableTitleWidget(title: c.title)))
                    .toList(),
                rows: filteredUsers.asMap().entries.map((e) {
                  final user = e.value;
                  final index = e.key;
                  List<ListingCell> cells = [];

                  for (var col in userColumns) {
                    if (!userSelectedColumns.contains(col.id)) continue;
                    switch (col.id) {
                      case 'sno':
                        cells.add(ListingCell(
                            child:
                                TableSubTitleWidget(subTitle: '${index + 1}')));
                        break;
                      case 'name':
                        cells.add(ListingCell(
                            child: TableSubTitleWidget(
                                subTitle: user.fullName ?? '-')));
                        break;
                      case 'email':
                        cells.add(ListingCell(
                            child: TableSubTitleWidget(
                                subTitle: user.email ?? '-')));
                        break;
                      case 'role':
                        cells.add(ListingCell(
                            child: TableSubTitleWidget(
                                subTitle: user.role ?? '-')));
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
    }

    if (section == UserOverviewTab.plants) {
      final allRows = state.plants.getCachedData();
      List filtered = allRows;
      if (plantStatus == PlantStatus.online) {
        filtered = allRows
            .where((p) => (p.status ?? '').toUpperCase() == 'ONLINE')
            .toList();
      } else if (plantStatus == PlantStatus.offline) {
        filtered = allRows
            .where((p) => (p.status ?? '').toUpperCase() == 'OFFLINE')
            .toList();
      } else if (plantStatus == PlantStatus.faults) {
        filtered = allRows
            .where((p) => (p.status ?? '').toUpperCase() == 'FAULT')
            .toList();
      }

      return EliosCommonCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Plant Overview', style: AppStyles.heading2()),
                Row(
                  children: [
                    UserOverviewStatusChip(
                      label: 'All',
                      count: state.plants.totalCount,
                      selected: plantStatus == PlantStatus.all,
                      onTap: () =>
                          setState(() => plantStatus = PlantStatus.all),
                    ),
                    const SizedBox(width: 8),
                    UserOverviewStatusChip(
                      label: 'Online',
                      count: state.plants.onlineCount,
                      selected: plantStatus == PlantStatus.online,
                      onTap: () =>
                          setState(() => plantStatus = PlantStatus.online),
                    ),
                    const SizedBox(width: 8),
                    UserOverviewStatusChip(
                      label: 'Offline',
                      count: state.plants.offlineCount,
                      selected: plantStatus == PlantStatus.offline,
                      onTap: () =>
                          setState(() => plantStatus = PlantStatus.offline),
                    ),
                    const SizedBox(width: 8),
                    UserOverviewStatusChip(
                      label: 'Faults',
                      count: state.plants.faultCount,
                      selected: plantStatus == PlantStatus.faults,
                      onTap: () =>
                          setState(() => plantStatus = PlantStatus.faults),
                    ),
                    const SizedBox(width: 12),
                    ColumnSelector(
                      columns: plantColumns,
                      selectedIds: plantSelectedColumns,
                      onToggle: (id) =>
                          setState(() => _toggle(plantSelectedColumns, id)),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListingTable(
                headerColor: const Color(0xffFAFAFA),
                columns: plantColumns
                    .where((c) => plantSelectedColumns.contains(c.id))
                    .map((c) =>
                        ListingColumn(title: TableTitleWidget(title: c.title)))
                    .toList(),
                rows: filtered.asMap().entries.map((e) {
                  final plant = e.value;
                  final index = e.key;
                  List<ListingCell> cells = [];

                  for (var col in plantColumns) {
                    if (!plantSelectedColumns.contains(col.id)) continue;
                    switch (col.id) {
                      case 'sno':
                        cells.add(ListingCell(
                            child:
                                TableSubTitleWidget(subTitle: '${index + 1}')));
                        break;
                      case 'name':
                        cells.add(ListingCell(
                            child: TableSubTitleWidget(
                                subTitle: plant.name ?? '-')));
                        break;
                      case 'location':
                        cells.add(ListingCell(
                            child: TableSubTitleWidget(
                                subTitle: plant.address ?? '-')));
                        break;
                      case 'capacity':
                        cells.add(ListingCell(
                            child: TableSubTitleWidget(
                                subTitle: '${plant.capacity ?? 0}')));
                        break;
                    }
                  }
                  return ListingRow(
                      cells: cells,
                      onTap: () async {
                          AppNavigation.goNamed(
                            RouteName.plantDetail,
                            pathParameters: {'plantId': plant.id ?? ''},
                            queryParameters: {
                              'autoId': plant.autoID ?? '',
                              'email': plant.customerEmail ?? '',
                              'plantName': plant.name ?? '',
                              'sign': '',
                            },
                          );
                      });
                }).toList(),
              ),
            ),
          ],
        ),
      );
    }

    return UserDevicesScreen();
  }

  void _toggle(Set<String> set, String id) {
    if (set.contains(id)) {
      set.remove(id);
    } else {
      set.add(id);
    }
  }

  List<String> _getRolesForUser() {
    return widget.userRole == 'ADMIN'
        ? subAdminRoles2
        : widget.userRole == 'SUB_ADMIN'
            ? subAdminRoles2
            : widget.userRole == 'DISTRIBUTOR'
                ? distributerRoles2
                : widget.userRole == 'INSTALLER'
                    ? installerRoles2
                    : customerRoles2;
  }
}
