import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/overlays/crud_pop_up_menu.dart';
import 'package:elios_app/core/widgets/overlays/filter_overlay/user_filter.dart';
import 'package:elios_app/core/widgets/overlays/sub_admin_overlay/subadmin_overaly_component.dart';
import 'package:elios_app/data/models/user_model/sub_admin_model.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/presentation/logic/users_management/user_cubit.dart';
import 'package:elios_app/presentation/logic/users_management/user_state.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/plant_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/translation/string_keys.dart';

import '../../../../core/styles/app_images.dart';
import '../../../../core/widgets/filter_widget.dart';
import '../../../../core/widgets/image_shell_component.dart';
import '../../../../data/enums/filter_enums.dart'; // Import StringKeys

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Text(
              "${widget.userRole.name.capitalizeFirst} ${StringKeys.list}", 
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xff4A4A68),
              ),
            ),
            const Spacer(),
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
        onTap:(){
showFilterDialog(
  context: context,
  filterType: FilterType.user,          
  onApply: (filters) {
    // cubit.applyPlantFilters(filters);
    
  },
  onReset: () {
    //  cubit.resetPlantFilters();
   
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
          child: BlocBuilder<UserCubit, UserState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              List<Map<String, dynamic>> filtered = state.users ?? [];
              if (selectedStatus != UserStatus.total) {
                String statusFilter = selectedStatus.name.toLowerCase();
                if (statusFilter == StringKeys.faultsText) statusFilter = StringKeys.faultsText;
                if (statusFilter == StringKeys.onlinText) statusFilter = StringKeys.onlinText;
                if (statusFilter == StringKeys.offlineText) statusFilter = StringKeys.offlineText;
                filtered = filtered
                    .where((user) =>
                        user['status'].toString().toLowerCase() ==
                        statusFilter.toLowerCase())
                    .toList();
              }
              if (searchController.text.isNotEmpty) {
                filtered = filtered
                    .where((user) =>
                        user['name']
                            .toString()
                            .toLowerCase()
                            .contains(searchController.text.toLowerCase()) ||
                        user['email']
                            .toString()
                            .toLowerCase()
                            .contains(searchController.text.toLowerCase()) ||
                        user['role']
                            .toString()
                            .toLowerCase()
                            .contains(searchController.text.toLowerCase()) ||
                        user['department']
                            .toString()
                            .toLowerCase()
                            .contains(searchController.text.toLowerCase()))
                    .toList();
              }
              if (selectedSubAdmins.isNotEmpty) {
                filtered = filtered.where((user) {
                  return selectedSubAdmins.any((sa) =>
                      user['assignUnder'] == sa.id ||
                      user['assignUnder'] == sa.name);
                }).toList();
              }
              return ListingTable(
                headerColor: const Color(0xffFAFAFA),
                columns: [
                  ListingColumn(title: Text(StringKeys.sNo, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.userName, style: headingStyle)),
                  ListingColumn(title: Text(StringKeys.email, style: headingStyle)),
                  ListingColumn(title: Text(StringKeys.roles, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.assignUnder, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.status, style: headingStyle)),
                  ListingColumn(
                      title: Text(StringKeys.actions, style: headingStyle)),
                ],
                rows: filtered.asMap().entries.map((entry) {
                  int index = entry.key;
                  Map<String, dynamic> user = entry.value;
                  return ListingRow(cells: [
                    ListingCell(
                        child: Text("${index + 1}", style: cellStyle)),
                    ListingCell(child: _userCell(user['name'], user['avatar'])),
                    ListingCell(child: Text(user['email'], style: cellStyle)),
                    ListingCell(child: Text(user['role'], style: cellStyle)),
                    ListingCell(
                        child: Text(user['assignUnder'] ?? 'N/A',
                            style: cellStyle)),
                    ListingCell(child: PlantIndicator(status: user['status'])),
                    ListingCell(
                      child: CrudPopUpMenu(
                        onView: () {
                          if (widget.userRole == UserRole.admin) {
                            AppNavigation.pushNamed(RouteName.devicemanagement);
                          } else {
                            AppNavigation.pushNamed(RouteName.plantDetail);
                          }
                        },
                        onEdit: () {},
                        onDelete: () =>
                            context.read<UserCubit>().deleteUser(user['id']),
                      ),
                    ),
                  ]);
                }).toList(),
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