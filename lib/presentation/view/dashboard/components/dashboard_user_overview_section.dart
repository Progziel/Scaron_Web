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

class DashboardUserOverviewSection extends StatefulWidget {
  const DashboardUserOverviewSection({super.key});

  @override
  State<DashboardUserOverviewSection> createState() => _DashboardUserOverviewSectionState();
}

class _DashboardUserOverviewSectionState extends State<DashboardUserOverviewSection> {
  @override
  Widget build(BuildContext context) {
    final cardData = [
      {
        'image': AppImages.subAdmin,
        'label': StringKeys.subAdmin, 
        'count': 5,
      },
      {
        'image': AppImages.distributors,
        'label': StringKeys.distributors, 
        'count': 96,
      },
      {
        'image': AppImages.installers,
        'label': StringKeys.installers, 
        'count': 26,
      },
      {
        'image': AppImages.endUsers,
        'label': StringKeys.endUsers, 
        'count': 82,
      },
    ];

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
  }
}

class _UserRoleCard extends StatelessWidget {
  final String image;
  final String label;
  final int count;

  const _UserRoleCard({
    required this.image,
    required this.label,
    required this.count,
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
              value: 0.6, // arbitrary value; customize per your data
              backgroundColor: const Color(0xFFF5F5F5),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}