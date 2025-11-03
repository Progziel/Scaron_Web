import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import '../../../../core/styles/app_images.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/elios_png_asset.dart';
import '../../../../initializer.dart';
import '../../../../navigation/route_name.dart';
import '../../../logic/home/side_panel/side_panel_cubit.dart';
import '../../../logic/dashboard/dashboard_cubit.dart';
import '../../../logic/dashboard/dashboard_state.dart';

class UserOverviewSection extends StatefulWidget {
  const UserOverviewSection({super.key});

  @override
  State<UserOverviewSection> createState() => _UserOverviewSectionState();
}

class _UserOverviewSectionState extends State<UserOverviewSection> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        final dashboardCount = state.dashboardCount;
  
  final userRole = localStorage.getUser()?.role;

  // return userRole == UserRole.admin
  //     ? [
        
  //     ]
  //     : userRole == UserRole.subAdmin
  //         ? subAdminRoles
  //         : userRole == UserRole.distributor
  //             ? distributerRoles
  //             : userRole == UserRole.installer
  //                 ? installerRoles
  //                 : customerRoles;

        final cardData = userRole == UserRole.admin 
        ? [
          {
            'image': AppImages.subAdmin,
            'label': StringKeys.subAdmin,
            'count': dashboardCount?.subAdminCount ?? 0,
          },
          {
            'image': AppImages.distributors,
            'label': StringKeys.distributors,
            'count': dashboardCount?.distributorCount ?? 0,
          },
          {
            'image': AppImages.installers,
            'label': StringKeys.installers,
            'count': dashboardCount?.installerCount ?? 0,
          },
          {
            'image': AppImages.endUsers,
            'label': StringKeys.endUsers,
            'count': dashboardCount?.customerCount ?? 0,
          },
        ]: userRole == UserRole.subAdmin ? [
    {
            'image': AppImages.distributors,
            'label': StringKeys.distributors,
            'count': dashboardCount?.distributorCount ?? 0,
          },
          {
            'image': AppImages.installers,
            'label': StringKeys.installers,
            'count': dashboardCount?.installerCount ?? 0,
          },
          {
            'image': AppImages.endUsers,
            'label': StringKeys.endUsers,
            'count': dashboardCount?.customerCount ?? 0,
          },
        ] :  userRole == UserRole.distributor
        ?[
            {
            'image': AppImages.installers,
            'label': StringKeys.installers,
            'count': dashboardCount?.installerCount ?? 0,
          },
          {
            'image': AppImages.endUsers,
            'label': StringKeys.endUsers,
            'count': dashboardCount?.customerCount ?? 0,
          },
        ]
        :userRole == UserRole.installer 
        ?[
           {
            'image': AppImages.endUsers,
            'label': StringKeys.endUsers,
            'count': dashboardCount?.customerCount ?? 0,
          },
        ] :[]
        ;
        final totalUsers = cardData.fold<int>(0, (sum, item) => sum + (item['count'] as int));

        return Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: EliosResponsiveness(
              mobile: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        StringKeys.userRoleOverview,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color(0xff4A4A68),
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          context.read<SidePanelCubit>().setSelectedChildIndex(
                                1,
                                0,
                                RouteName.users,
                                arguments: {
                                  'role': UserRole.admin,
                                },
                                toggle: true,
                              );
                        },
                        child: Row(
                          children: [
                            Text(
                              StringKeys.viewAll,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            EliosPngAsset(image: AppImages.arrowTo),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: cardData.map((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                        child: _UserRoleCard(
                          image: item['image'] as String,
                          label: item['label'] as String,
                          count: item['count'] as int,
                          totalUsers: totalUsers,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              desktop: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        StringKeys.userRoleOverview,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color(0xff4A4A68),
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          context.read<SidePanelCubit>().setSelectedChildIndex(
                                1,
                                0,
                                RouteName.users,
                                arguments: {
                                  'role': UserRole.admin,
                                },
                                toggle: true,
                              );
                        },
                        child: Row(
                          children: [
                            Text(
                              StringKeys.viewAll,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            EliosPngAsset(image: AppImages.arrowTo),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: cardData.map((item) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            child: _UserRoleCard(
                              image: item['image'] as String,
                              label: item['label'] as String,
                              count: item['count'] as int,
                              totalUsers: totalUsers,
                            ),
                          ),
                        )).toList(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _UserRoleCard extends StatelessWidget {
  final String image;
  final String label;
  final int count;
  final int totalUsers;

  const _UserRoleCard({
    required this.image,
    required this.label,
    required this.count,
    required this.totalUsers,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EliosPngAsset(
              image: image,
              height: 50,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF34305E),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          '$count',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            color: Color(0xFF34305E),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: double.infinity,
          height: 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: totalUsers > 0 ? count / totalUsers : 0.0,
              backgroundColor: const Color(0xFFF5F5F5),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}