import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/date_helpers.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/core/widgets/media_widgets/show_image_widget.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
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
  final bool showViewBn;
  const DashboardActivityScreen({super.key, required this.showViewBn});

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
          return Center(child: NoDataWidget(onTap: (){context.read<ActivityLogCubit>().refresh();},));
        }
        final logs = state.logsPaginate.getCachedData();

        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    StringKeys.activityLogText,
                    style: AppStyles.subHeading()
                  ),
                  const Spacer(),
                  if(showViewBn == true)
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
                    // ListingColumn(
                    //   title: TableTitleWidget(title: StringKeys.id),
                    //   // fixedWidth: 40
                    // ),
                    ListingColumn(title: TableTitleWidget(title:  StringKeys.userName),  fixedWidth: 200),
                    ListingColumn(title: TableTitleWidget(title:  StringKeys.roles)),
                    ListingColumn(title: TableTitleWidget(title:  StringKeys.actions)),
                    ListingColumn(title: TableTitleWidget(title:  StringKeys.timeStampText)),
                  ],
                  rows: logs.map((log) {
                    return ListingRow(cells: [
                      // ListingCell(
                      //   child: TableSubTitleWidget(
                      //    subTitle:  log.id.toString(),
                      //    maxLines: 1,
                      //     // style: const TextStyle(
                      //     //   fontWeight: FontWeight.w500,
                      //     //   fontSize: 15,
                      //     //   color: Color(0xffA3A3A3),
                      //     // ),
                      //   ),
                      // ),
                      ListingCell(
                        child:
                            _userCell(log.fullName?? '', log.imageUrl ?? ''),
                      ),
                      ListingCell(
                        child: TableSubTitleWidget(
                         subTitle:  log.role ?? '',
                         
                        ),
                      ),
                      ListingCell(
                        child: TableSubTitleWidget(
                        subTitle:   log.action ?? '',
                        textAlign: TextAlign.center,
              
                        ),
                      ),
                      ListingCell(
                        child: TableSubTitleWidget(
                         subTitle:  log.createdAt != null
                              ? DateHelpers.formatDate(log.createdAt ?? DateTime.now())
                              : '',
                         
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
        CustomCircularImage( 
          height: 35,
          width: 35,
          isBorder: true,path: avatarPath,),
        const SizedBox(width: 8),
        TableSubTitleWidget(
         subTitle:  name,
         maxLines: 2,
         
          
        ),
      ],
    );
  }
}
