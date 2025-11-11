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
import '../../../../core/widgets/overlays/elios_alert_dialog.dart';
import '../../../../core/widgets/table_title_widget.dart';
import '../../../../data/enums/filter_enums.dart'; // Import StringKeys
import '../../../../initializer.dart';
import '../../../../core/widgets/elios_dropdown.dart';
import '../../../../core/widgets/pagination_widget.dart';

enum UserStatus { total, online, offline, faults }

class UserList extends StatefulWidget {


  const UserList({super.key, });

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

        // ✅ GET SELECTED ROLE FROM STATE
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

        // Ensure dropdown selection is valid for the current user's visible roles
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                   Text(
                    'Users List',
                    style: AppStyles.subHeading()
                  ),
                  const Spacer(),
                  // ✅ Role dropdown - CONNECTED TO STATE
                  SizedBox(
                    width: 200,
                    child: EliosDropdown<String>(
                      items: roleItems,
                      selectedItem: selectedRoleLabel,
                      height: 45, // match search field height
                      hintText: StringKeys.selectRole,
                      getLabel: (s) => s,
                      onItemSelected: (value) {
                        if (value == null) return;
                        // ✅ TRIGGER FILTER WHEN ROLE IS SELECTED - THIS WILL REFRESH THE LIST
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
              // ✅ SHOW BUTTON ONLY IF allowUserCreation IS TRUE AND USER IS NOT END USER
              if ((localStorage.getUser()?.allowUserCreation ?? false) && 
                  localStorage.getUser()?.role != UserRole.endUser) ...[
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
              // ✅ ADD SPACING ONLY IF BUTTON IS SHOWN
              if ((localStorage.getUser()?.allowUserCreation ?? false) && 
                  localStorage.getUser()?.role != UserRole.endUser)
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
                      fixedWidth: 40,
                        title: TableTitleWidget(
                        
                        title:  StringKeys.sNo,)),
                    ListingColumn(
                        title: TableTitleWidget(title:  StringKeys.userName, )),
                    ListingColumn(
                        title: TableTitleWidget(title:  StringKeys.email, )),
                    ListingColumn(
                        title: TableTitleWidget(title:  StringKeys.roles, )),
                    ListingColumn(
                        title: TableTitleWidget(title:  StringKeys.assignUnder, )),
                    ListingColumn(
                        title: TableTitleWidget(title:  StringKeys.status, )),
                    ListingColumn(
                        title: TableTitleWidget(title:  StringKeys.actions, )),
                  ],
                  rows: filtered.asMap().entries.map((entry) {
                    int index = entry.key;
                    final user = entry.value;
                    // Calculate SN based on current page: page 1 = 1-10, page 2 = 11-20, etc.
                    final currentPage = state.users.currentPage;
                    final itemsPerPage = 10;
                    final sn = ((currentPage - 1) * itemsPerPage) + index + 1;
                    return ListingRow(cells: [
                      ListingCell(child: TableSubTitleWidget(subTitle:  "$sn",)),
                      ListingCell(
                          child: _userCell(
                              user.fullName ?? '-', AppImages.dummyUser)),
                      ListingCell(
                          child: TableSubTitleWidget(subTitle:  user.email ?? '-',)),
                      ListingCell(
                          child: TableSubTitleWidget(subTitle:  user.role ?? '-',)),
                      ListingCell(
                          child: TableSubTitleWidget(subTitle:  user.parent?.fullName ?? 'N/A',
                              )),
                      ListingCell(
                          child: UserIndicator(
                              status: user.isActive ?? false , 
                              statusText: user.isActive ?? false ? StringKeys.active :  StringKeys.inActive,)),
                      ListingCell(
                        child: CrudPopUpMenu(
                          onView: () {
                            final id = user.id ?? '';
                            AppNavigation.pushNamed(RouteName.userOverview, extra: {'userId':id, 'userRole': user.role});
                          },
                          onEdit: () {
                            final id = user.id ?? '';
                            AppNavigation.pushNamed(RouteName.userEditTabView, extra:{'userId':id, 'userRole': user.role} );
                          },
                          onDelete: () {
                             showDialog(
                                        context: context,
                                        builder: (context) {
                                          return EliosAlertDialog(
                                            asset: AppImages.bin,
                                            title: StringKeys.deleteUserText,
                                            buttonText:
                                                StringKeys.deleteUserContext,
                                            subTitle: StringKeys
                                                .deletePlatntsubtitleText,
                                            onTap: () {
                                              Navigator.pop(context);
                                             userMgmtCubit.deleteUser(user.id ?? '',context);
                                            },
                                          );
                                        });
                          }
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
                    // Pagination widget at bottom - show always when there are items
                    if (state.users.totalCount > 0)
                      PaginationWidget(
                        currentPage: state.users.currentPage,
                        totalPages: state.users.totalPages > 0 ? state.users.totalPages : 1,
                        totalItems: state.users.totalCount,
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
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomCircularImage(isBorder: true,path: avatarPath,),
        // CircleAvatar(
        //   radius: 16,
        //   backgroundImage: AssetImage(avatarPath),
        // ),
        const SizedBox(width: 8),
        Expanded(
          child: TableSubTitleWidget(
          subTitle:   name,
          
          ),
        ),
      ],
    );
  }
}
