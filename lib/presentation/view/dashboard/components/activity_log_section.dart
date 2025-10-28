import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../core/widgets/listing_table/listing_table.dart';
import '../../../../navigation/route_name.dart';
import '../../../logic/home/side_panel/side_panel_cubit.dart';
import '../../../logic/dashboard/dashboard_cubit.dart';
import '../../../logic/dashboard/dashboard_state.dart';

class ActivityLogSection extends StatelessWidget {
  const ActivityLogSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardCubit(),
      child: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          if (state.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          final logs = state.activityLogs ?? [];

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.grey.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Activity log",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xff4A4A68),
                        fontSize: 20,
                      ),
                    ),
                    Spacer(),
                    TextButton(
                      onPressed: () {
                        context.read<SidePanelCubit>().setSelectedIndex(
                              6,
                              context,
                              RouteName.activityLogs,
                            );
                      },
                      child: Row(
                        children: [
                          const Text(
                            'View All ',
                            style: TextStyle(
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
                Expanded(
                  child: ListingTable(
                    headerColor: Color(0xffFAFAFA),
                    columns: [
                      ListingColumn(
                        title: const Text("S.no"),
                        fixedWidth: 60,
                      ),
                      ListingColumn(title: const Text("User Name")),
                      ListingColumn(title: const Text("Role")),
                      ListingColumn(title: const Text("Actions")),
                      ListingColumn(title: const Text("Timestamp")),
                    ],
                    rows: logs.map((log) {
                      return ListingRow(cells: [
                        ListingCell(
                          child: Text(
                            log['id'].toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                              color: Color(0xffA3A3A3),
                            ),
                          ),
                        ),
                        ListingCell(
                          child: _userCell(log['userName'], AppImages.dummyUser),
                        ),
                        ListingCell(
                          child: Text(
                            log['role'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                              color: Color(0xffA3A3A3),
                            ),
                          ),
                        ),
                        ListingCell(
                          child: Text(
                            log['action'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                              color: Color(0xffA3A3A3),
                            ),
                          ),
                        ),
                        ListingCell(
                          child: Text(
                            log['timestamp'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                              color: Color(0xffA3A3A3),
                            ),
                          ),
                        ),
                      ]);
                    }).toList(),
                  ),
                ),
              ],
            )
          );
        },
      ),
    );
  }

  Widget _userCell(String name, String avatarPath) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 14,
          backgroundImage: AssetImage(avatarPath),
        ),
        const SizedBox(width: 8),
        Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: Color(0xffA3A3A3),
          ),
        ),
      ],
    );
  }
}