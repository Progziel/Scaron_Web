import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_state.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_cubit.dart';
import 'package:elios_app/presentation/logic/home/side_panel/side_panel_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../core/widgets/listing_table/listing_table.dart';
import '../../../../navigation/route_name.dart';
import '../../../../core/widgets/shimmer/table_shimmer.dart';

class DashboardActivityScreen extends StatelessWidget {
  const DashboardActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityLogCubit, ActivityLogState>(
      builder: (context, state) {
        if (state.isLoading && state.logsPaginate.getCachedData().isEmpty) {
          return const TableShimmer(
            rowCount: 5,
            columnCount: 5,
          );
        }
        if (state.errorMessage != null) {
          return Center(child: Text("Error: ${state.errorMessage}"));
        }
        final logs = state.logsPaginate.getCachedData();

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
                    StringKeys.activityLogText,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4A4A68),
                      fontSize: 20,
                    ),
                  ),
                  const Spacer(),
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
                          StringKeys.viewAll,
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
                  headerColor: const Color(0xffFAFAFA),
                  columns: [
                    ListingColumn(
                      title: Text("S.no"),
                      fixedWidth: 60,
                    ),
                    ListingColumn(title: Text(StringKeys.userName)),
                    ListingColumn(title: Text(StringKeys.roles)),
                    ListingColumn(title: Text(StringKeys.actions)),
                    ListingColumn(title: Text(StringKeys.timeStampText)),
                  ],
                  rows: logs.map((log) {
                    return ListingRow(cells: [
                      ListingCell(
                        child: Text(
                          log.id.toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                            color: Color(0xffA3A3A3),
                          ),
                        ),
                      ),
                      ListingCell(
                        child:
                            _userCell(log.fullName ?? '', AppImages.dummyUser),
                      ),
                      ListingCell(
                        child: Text(
                          log.role ?? '',
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                            color: Color(0xffA3A3A3),
                          ),
                        ),
                      ),
                      ListingCell(
                        child: Text(
                          log.action ?? '',
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                            color: Color(0xffA3A3A3),
                          ),
                        ),
                      ),
                      ListingCell(
                        child: Text(
                          log.createdAt != null
                              ? log.createdAt!.toIso8601String()
                              : '',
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
          ),
        );
      },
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
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: Color(0xffA3A3A3),
          ),
        ),
      ],
    );
  }
}
