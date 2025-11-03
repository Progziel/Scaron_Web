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
import '../../../logic/users_management/user_overview/user_overview_cubit.dart';
import '../../../logic/users_management/user_overview/user_overview_state.dart';
import 'package:elios_app/data/enums/plant_enums.dart';
import 'package:elios_app/presentation/view/user_management/components/user_overview_kpi_box.dart';
import 'package:elios_app/presentation/view/user_management/components/user_overview_status_chip.dart';

enum UserOverviewTab { users, plants, devices }

class UserOverviewScreen extends StatefulWidget {
  final String userId;
  const UserOverviewScreen({super.key, required this.userId});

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
                Row(
                  children: [
                    Expanded(
                      child: UserOverviewKpiBox(
                        title: 'Users',
                        value: state.users.length.toString(),
                        color: const Color(0xFF5C6BC0),
                        selected: section == UserOverviewTab.users,
                        onTap: () => setState(() => section = UserOverviewTab.users),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: UserOverviewKpiBox(
                        title: 'Plants',
                        value: state.plants.totalCount.toString(),
                        color: AppColors.primary,
                        selected: section == UserOverviewTab.plants,
                        onTap: () => setState(() => section = UserOverviewTab.plants),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: UserOverviewKpiBox(
                        title: 'Devices',
                        value: state.devices.length.toString(),
                        color: const Color(0xFFFFB74D),
                        selected: section == UserOverviewTab.devices,
                        onTap: () => setState(() => section = UserOverviewTab.devices),
                      ),
                    ),
                  ],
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
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    // Show based on selected section
    if (section == UserOverviewTab.users) {
      final roleOptions = ['All', 'Sub Admin', 'Distributor', 'Installer', 'Customer'];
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
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 220,
                child: EliosDropdown<String>(
                  items: roleOptions,
                  selectedItem: userRoleFilter,
                  labelText: 'Select Role',
                  getLabel: (s) => s,
                  onItemSelected: (v) => setState(() => userRoleFilter = v ?? 'All'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListingTable(
              headerColor: const Color(0xffFAFAFA),
              columns: [
                ListingColumn(title: Text(StringKeys.sNo, style: headingStyle)),
                ListingColumn(title: Text(StringKeys.userName, style: headingStyle)),
                ListingColumn(title: Text(StringKeys.email, style: headingStyle)),
                ListingColumn(title: Text(StringKeys.roles, style: headingStyle)),
              ],
              rows: rows
                  .asMap()
                  .entries
                  .map((e) => ListingRow(cells: [
                        ListingCell(child: Text('${e.key + 1}', style: cellStyle)),
                        ListingCell(child: Text(e.value.fullName ?? '-', style: cellStyle)),
                        ListingCell(child: Text(e.value.email ?? '-', style: cellStyle)),
                        ListingCell(child: Text(e.value.role ?? '-', style: cellStyle)),
                      ]))
                  .toList(),
            ),
          ),
        ],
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
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text('Plant Overview', style: headingStyle.copyWith(fontSize: 16)),
          const SizedBox(height: 10),
          Row(children: [
            UserOverviewStatusChip(
              label: 'Online',
              count: state.plants.onlineCount,
              selected: plantStatus == PlantStatus.online,
              onTap: () => setState(() => plantStatus = PlantStatus.online),
            ),
            const SizedBox(width: 8),
            UserOverviewStatusChip(
              label: 'Offline',
              count: state.plants.offlineCount,
              selected: plantStatus == PlantStatus.offline,
              onTap: () => setState(() => plantStatus = PlantStatus.offline),
            ),
            const SizedBox(width: 8),
            UserOverviewStatusChip(
              label: 'Faults',
              count: state.plants.faultCount,
              selected: plantStatus == PlantStatus.faults,
              onTap: () => setState(() => plantStatus = PlantStatus.faults),
            ),
          ]),
          const SizedBox(height: 12),
          Expanded(
            child: ListingTable(
              headerColor: const Color(0xffFAFAFA),
              columns: [
                ListingColumn(title: Text(StringKeys.sNo, style: headingStyle)),
                ListingColumn(title: Text('Plant Name', style: headingStyle)),
                ListingColumn(title: Text('Location', style: headingStyle)),
                ListingColumn(title: Text('Capacity', style: headingStyle)),
                ListingColumn(
                    title: Text(StringKeys.actions, style: headingStyle)),
              ],
              rows: filtered
                  .asMap()
                  .entries
                  .map((e) => ListingRow(cells: [
                        ListingCell(
                            child: Text('${e.key + 1}', style: cellStyle)),
                        ListingCell(
                            child: Text(e.value.name ?? '-', style: cellStyle)),
                        ListingCell(
                            child:
                                Text(e.value.address ?? '-', style: cellStyle)),
                        ListingCell(
                            child: Text('${e.value.capacity ?? 0}',
                                style: cellStyle)),
                        ListingCell(
                            child: const Icon(Icons.more_vert,
                                color: AppColors.textBlack)),
                      ]))
                  .toList(),
            ),
          ),
        ],
      );
    }
    // Devices overview with INVERTER / BATTERY
    // Show current list count; backend doesn't return split counts yet
    final inverterCount = state.deviceType == 'INVERTER' ? state.devices.length : 0;
    final batteryCount = state.deviceType == 'BATTERY' ? state.devices.length : 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          UserOverviewStatusChip(label: 'Inverter', count: inverterCount, selected: state.deviceType == 'INVERTER', onTap: () => context.read<UserOverviewCubit>().changeDeviceType('INVERTER')),
          const SizedBox(width: 8),
          UserOverviewStatusChip(label: 'Battery', count: batteryCount, selected: state.deviceType == 'BATTERY', onTap: () => context.read<UserOverviewCubit>().changeDeviceType('BATTERY')),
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
                    ListingColumn(title: Text(StringKeys.sNo, style: headingStyle)),
                    ListingColumn(title: Text('Device Type', style: headingStyle)),
                    ListingColumn(title: Text('SN', style: headingStyle)),
                    ListingColumn(title: Text('Status', style: headingStyle)),
                    ListingColumn(title: Text('Owner', style: headingStyle)),
                  ],
                  rows: state.devices.asMap().entries.map((e) => ListingRow(cells: [
                    ListingCell(child: Text('${e.key + 1}', style: cellStyle)),
                    ListingCell(child: Text((e.value.deviceType ?? '-').toString(), style: cellStyle)),
                    ListingCell(child: Text((e.value.goodsId ?? e.value.sn ?? '-').toString(), style: cellStyle)),
                    ListingCell(child: Text((e.value.status ?? '-').toString(), style: cellStyle)),
                    ListingCell(child: Text((e.value.customerEmail ?? '-').toString(), style: cellStyle)),
                  ])).toList(),
                ),
        ),
      ],
    );
  }
}
