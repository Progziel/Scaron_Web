import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../core/styles/app_images.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/elios_png_asset.dart';
import '../../../../navigation/route_name.dart';
import '../../../logic/home/side_panel/side_panel_cubit.dart';

class UserOverviewSection extends StatefulWidget {
  const UserOverviewSection({super.key});

  @override
  State<UserOverviewSection> createState() => _UserOverviewSectionState();
}

class _UserOverviewSectionState extends State<UserOverviewSection> {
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

    // Convert cardData to chart data
    final chartData = cardData.map((item) {
      final total = cardData.fold(0, (sum, item) => sum + (item['count'] as int));
      final percentage = (item['count'] as int) / total * 100;
      return ChartData(
        item['label'] as String,
        item['count'] as int,
        percentage,
      );
    }).toList();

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
              const SizedBox(height: 10),
              Column(
                children: cardData.map((item) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: _UserRoleCard(
                      image: item['image'] as String,
                      label: item['label'] as String,
                      count: item['count'] as int,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
              _PieChartSection(data: chartData),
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
              const SizedBox(height: 30),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...cardData.map((item) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: _UserRoleCard(
                            image: item['image'] as String,
                            label: item['label'] as String,
                            count: item['count'] as int,
                          ),
                        ),
                      )).toList(),
                  const SizedBox(width: 30),
                  Expanded(
                    child: _PieChartSection(data: chartData),
                  ),
                ],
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

class _PieChartSection extends StatelessWidget {
  final List<ChartData> data;

  const _PieChartSection({required this.data});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: SfCircularChart(
        series: <CircularSeries>[
          PieSeries<ChartData, String>(
            dataSource: data,
            xValueMapper: (ChartData data, _) => data.label,
            yValueMapper: (ChartData data, _) => data.count,
            dataLabelMapper: (ChartData data, _) => '${data.percentage.toStringAsFixed(1)}%',
            dataLabelSettings: const DataLabelSettings(
              isVisible: true,
              textStyle: TextStyle(
                fontSize: 10,
                color: Colors.black,
              ),
            ),
            pointColorMapper: (ChartData data, _) => _getColor(data.label),
          ),
        ],
      ),
    );
  }

  Color _getColor(String label) {
    switch (label) {
      case StringKeys.subAdmin: 
        return const Color(0xFFFF6384); // Red
      case StringKeys.distributors: 
        return const Color(0xFF36A2EB); // Blue
      case StringKeys.installers: 
        return const Color(0xFFFFCE56); // Yellow
      case StringKeys.endUsers: 
        return const Color(0xFF4BC0C0); // Teal
      default:
        return Colors.grey;
    }
  }
}

class ChartData {
  final String label;
  final int count;
  final double percentage;

  ChartData(this.label, this.count, this.percentage);
}