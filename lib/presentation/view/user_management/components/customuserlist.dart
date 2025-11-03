import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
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
import '../../../../data/enums/filter_enums.dart'; // Import StringKeys
import '../../../../initializer.dart';
import '../../../../core/widgets/elios_dropdown.dart';

enum UserStatus { total, online, offline, faults }

class UserList extends StatefulWidget {
  final UserRole userRole;

  const UserList({super.key, required this.userRole});

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  UserStatus selectedStatus = UserStatus.total;
  TextEditingController searchController = TextEditingController();
  List<SubAdminModel> selectedSubAdmins = [];

  void onSubAdminsChanged(List<SubAdminModel> updatedSubAdmins) {
    setState(() {
      selectedSubAdmins =
          updatedSubAdmins.where((sa) => sa.isSelected).toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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

    String? selectedRoleLabel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const Text(
              'Users List',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xff4A4A68),
              ),
            ),
            const Spacer(),
            // Role dropdown (same behavior as filter widget)
            SizedBox(
              width: 200,
              child: EliosDropdown<String>(
                items: roleItems,
                selectedItem: selectedRoleLabel ?? 'All',
                height: 45, // match search field height
                hintText: StringKeys.selectRole,
                getLabel: (s) => s,
                onItemSelected: (value) {
                  selectedRoleLabel = value;
                  if (value == null) return;
                  switch (value) {
                    case 'All':
                      userMgmtCubit.filterByStatus(UserFilterRole.all);
                      break;
                    case 'Sub Admin':
                      userMgmtCubit.filterByStatus(UserFilterRole.subAdmin);
                      break;
                    case 'Distributor':
                      userMgmtCubit.filterByStatus(UserFilterRole.distributor);
                      break;
                    case 'Installer':
                      userMgmtCubit.filterByStatus(UserFilterRole.installer);
                      break;
                    case 'Customer':
                      userMgmtCubit.filterByStatus(UserFilterRole.endUser);
                      break;
                  }
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: EliosSearchField(
                controller: searchController,
                // onChanged: (value) => setState(() {}),
              ),
            ),
            // const SizedBox(width: 12),
            // SubAdminOverlay(
            //   onSubAdminsChanged: onSubAdminsChanged,
            // ),
            const SizedBox(width: 12),
            if (widget.userRole != UserRole.endUser) ...[
              CustomButton(
                height: 45,
                width: 200,
                title: StringKeys.addUserText,
                backgroundColor: AppColors.primary,
                borderRadius: 10,
                onTap: () async {
                  AppNavigation.pushReplacementNamed(RouteName.adduserpage);
                },
              ),
            ],
            const SizedBox(width: 12),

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
                    context.read<UserManagementCubit>().resetUserFilters();
                  },
                );
              },
              image: AppImages.filter,
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Divider(
          height: 1,
          color: Color.fromARGB(255, 193, 193, 193),
        ),
        const SizedBox(height: 16),
        Flexible(
          fit: FlexFit.loose,
          child: BlocBuilder<UserManagementCubit, UserManagementState>(
            builder: (context, state) {
              final cubit = context.read<UserManagementCubit>();
              final allUsers = state.users.getCachedData();
              var filtered = allUsers.where((u) {
                return (u.fullName ?? '')
                        .toLowerCase()
                        .contains(searchController.text.toLowerCase()) ||
                    (u.email ?? '')
                        .toLowerCase()
                        .contains(searchController.text.toLowerCase()) ||
                    (u.role ?? '')
                        .toLowerCase()
                        .contains(searchController.text.toLowerCase());
              }).toList();

              if (state.isLoading && filtered.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (filtered.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.people_outline,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "No users found",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return Column(
                children: [
                  Expanded(
                    child: ListingTable(
                      scrollController: cubit.scrollController,
                      headerColor: const Color(0xffFAFAFA),
                      columns: [
                  ListingColumn(
                      title: Text(StringKeys.sNo, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.userName, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.email, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.roles, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.assignUnder, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.status, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.actions, style: headingStyle)),
                ],
                rows: filtered.asMap().entries.map((entry) {
                  int index = entry.key;
                  final user = entry.value;
                  return ListingRow(cells: [
                    ListingCell(child: Text("${index + 1}", style: cellStyle)),
                    ListingCell(
                        child: _userCell(
                            user.fullName ?? '-', AppImages.dummyUser)),
                    ListingCell(
                        child: Text(user.email ?? '-', style: cellStyle)),
                    ListingCell(
                        child: Text(user.role ?? '-', style: cellStyle)),
                    ListingCell(
                        child: Text(user.parent?.fullName ?? 'N/A',
                            style: cellStyle)),
                    ListingCell(
                        child: PlantIndicator(
                            status: (user.isActive ?? false)
                                ? 'Online'
                                : 'Offline')),
                    ListingCell(
                      child: CrudPopUpMenu(
                        onView: () {
                          final id = user.id ?? '';
                          AppNavigation.pushNamed(RouteName.userOverview, extra: id);
                        },
                        onEdit: () {
                          final id = user.id ?? '';
                          AppNavigation.pushNamed(RouteName.userEditTabView, extra: id);
                        },
                        onDelete: () => context
                            .read<UserManagementCubit>()
                            .deleteUser(user.id ?? ''),
                      ),
                    ),
                  ]);
                }).toList(),
                    ),
                  ),
                  // Pagination loading indicator
                  if (state.isPaginationLoading && filtered.isNotEmpty)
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
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Loading more users...',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  // Show "No more users" when reached max
                  if (state.hasReachedMax && filtered.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'All users loaded',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _userCell(String name, String avatarPath) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundImage: AssetImage(avatarPath),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            name,
            style: cellStyle,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
