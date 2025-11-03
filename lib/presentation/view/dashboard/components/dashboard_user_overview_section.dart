import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import '../../../../core/styles/app_images.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/elios_png_asset.dart';
import '../../../../navigation/route_name.dart';
import '../../../logic/home/side_panel/side_panel_cubit.dart';
import '../../../logic/dashboard/dashboard_cubit.dart';
import '../../../logic/dashboard/dashboard_state.dart';
import '../../../../core/widgets/shimmer/table_shimmer.dart';
import 'package:shimmer/shimmer.dart'; 

class DashboardUserOverviewSection extends StatefulWidget {
  const DashboardUserOverviewSection({super.key});

  @override
  State<DashboardUserOverviewSection> createState() => _DashboardUserOverviewSectionState();
}

class _DashboardUserOverviewSectionState extends State<DashboardUserOverviewSection> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        // Show loading state
        if (state.isLoadingCount) {
          return Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header shimmer
                  Row(
                    children: [
                      Container(
                        width: 180,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 80,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Cards shimmer
                  Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        4,
                        (index) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            child: UserRoleCardShimmer(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // Show error state
        if (state.errorMessage != null) {
          return Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.error_outline, color: Colors.red[400], size: 48),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${state.errorMessage}',
                      style: TextStyle(color: Colors.red[600]),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<DashboardCubit>().refreshDashboardCount();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // Show data or fallback
        final dashboardCount = state.dashboardCount;
        final cardData = [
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
        ];

        // Calculate total for progress bar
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
                          fontSize: 20,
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
                  const SizedBox(height: 20),
                  Column(
                    children: cardData.map((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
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
                          fontSize: 20,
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
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: cardData.map((item) {
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: _UserRoleCard(
                            image: item['image'] as String,
                            label: item['label'] as String,
                            count: item['count'] as int,
                            totalUsers: totalUsers,
                          ),
                        ),
                      );
                    }).toList(),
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
              height: 60,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF34305E),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '$count',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 32,
            color: Color(0xFF34305E),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: double.infinity,
          height: 7,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: totalUsers > 0 ? count / totalUsers : 0.0, // Calculate percentage based on actual data
              backgroundColor: const Color(0xFFF5F5F5),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}