import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';

import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import '../../../../data/app_data/user_roles.dart';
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
  const UserOverviewScreen({super.key, required this.userId,required this.userRole});

  @override
  State<UserOverviewScreen> createState() => _UserOverviewScreenState();
}

class _UserOverviewScreenState extends State<UserOverviewScreen> {
  // which section to show in the bottom box
  UserOverviewTab section = UserOverviewTab.users;
  // for plant overview: only these three per request
  PlantStatus plantStatus = PlantStatus.online;

  static const TextStyle headingStyle = TextStyle(
    fontWeight: FontWeight.w600,
    color: Color(0xFF4A4A68),
    fontSize: 14,
  );
  static const TextStyle cellStyle = TextStyle(
    color: Color(0xFF34305E),
    fontSize: 13,
  );

  String userRoleFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserOverviewCubit(userId: widget.userId),
      child: BlocBuilder<UserOverviewCubit, UserOverviewState>(
        builder: (context, state) {
          return EliosResponsiveness(
            desktop: Column(
              children: [
                const SizedBox(height: 4),
                // KPI summary boxes (clickable)
                EliosCommonCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringKeys.overView,
                        style: AppStyles.heading2(),
                      ),
                      SpaceH20(),
                      Row(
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
                              onTap: () => setState(
                                  () => section = UserOverviewTab.users),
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
                              onTap: () => setState(
                                  () => section = UserOverviewTab.plants),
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
                              onTap: () => setState(
                                  () => section = UserOverviewTab.devices),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(child: _buildBody(state)),
              ],
            ),
            mobile: SingleChildScrollView(child: _buildBody(state)),
          );
        },
      ),
    );
  }

  Widget _buildBody(UserOverviewState state) {
    List<String> getRolesForUser() {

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

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    // Show based on selected section
    if (section == UserOverviewTab.users) {
      final roleOptions = getRolesForUser();
      // [
      //   'All',
      //   'Sub Admin',
      //   'Distributor',
      //   'Installer',
      //   'Customer'
      // ];
      final rows = state.users.where((u) {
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
            Align(
              alignment: Alignment.topRight,
              child: SizedBox(
                width: 300,
                child: EliosDropdown<String>(
                  items: roleOptions,
                  selectedItem: userRoleFilter,
                  getLabel: (s) => s,
                  onItemSelected: (v) =>
                      setState(() => userRoleFilter = v ?? 'All'),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListingTable(
                headerColor: const Color(0xffFAFAFA),
                columns: [
                  ListingColumn(
                      title: TableTitleWidget(
                    title: StringKeys.sNo,
                  )),
                  ListingColumn(
                      title: TableTitleWidget(
                    title: StringKeys.userName,
                  )),
                  ListingColumn(
                      title: TableTitleWidget(
                    title: StringKeys.email,
                  )),
                  ListingColumn(
                      title: TableTitleWidget(
                    title: StringKeys.roles,
                  )),
                ],
                rows: rows
                    .asMap()
                    .entries
                    .map((e) => ListingRow(cells: [
                          ListingCell(
                              child: TableSubTitleWidget(
                            subTitle: '${e.key + 1}',
                          )),
                          ListingCell(
                              child: TableSubTitleWidget(
                                  subTitle: e.value.fullName ?? '-')),
                          ListingCell(
                              child: TableSubTitleWidget(
                                  subTitle: e.value.email ?? '-')),
                          ListingCell(
                              child: TableSubTitleWidget(
                                  subTitle: e.value.role ?? '-')),
                        ]))
                    .toList(),
              ),
            ),
          ],
        ),
      );
    }
    if (section == UserOverviewTab.plants) {
      // Plant Overview section title + status chips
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
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Plant Overview', style: AppStyles.heading2()),
              Row(
                children: [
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
                ],
              )
            ]),
            const SizedBox(height: 12),
            Expanded(
              child: ListingTable(
                headerColor: const Color(0xffFAFAFA),
                columns: [
                  ListingColumn(
                      title: TableTitleWidget(
                    title: StringKeys.sNo,
                  )),
                  ListingColumn(
                      title: TableTitleWidget(
                    title: StringKeys.plantName,
                  )),
                  ListingColumn(
                      title: TableTitleWidget(
                    title: StringKeys.location,
                  )),
                  ListingColumn(
                      title: TableTitleWidget(
                    title: StringKeys.capacity,
                  )),
                  ListingColumn(
                      title: TableTitleWidget(
                    title: StringKeys.actions,
                  )),
                ],
                rows: filtered
                    .asMap()
                    .entries
                    .map((e) => ListingRow(cells: [
                          ListingCell(
                              child: TableSubTitleWidget(
                            subTitle: '${e.key + 1}',
                          )),
                          ListingCell(
                              child: TableSubTitleWidget(
                            subTitle: e.value.name ?? '-',
                          )),
                          ListingCell(
                              child: TableSubTitleWidget(
                            subTitle: e.value.address ?? '-',
                          )),
                          ListingCell(
                              child: TableSubTitleWidget(
                            subTitle: '${e.value.capacity ?? 0}',
                          )),
                          ListingCell(
                              child: const Icon(Icons.more_vert,
                                  color: AppColors.textBlack)),
                        ]))
                    .toList(),
              ),
            ),
          ],
        ),
      );
    }
    // Devices overview with INVERTER / BATTERY
    // Show current list count; backend doesn't return split counts yet
 
    return UserDevicesScreen();
  }
}
