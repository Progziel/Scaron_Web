import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';

import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/table_title_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/styles/app_styles.dart';
import '../../../../../core/widgets/app_indicator.dart';
import '../../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../../core/widgets/listing_table/listing_table.dart';

import '../../../../../initializer.dart';
import '../../../../logic/reporting/reportingcubit.dart';
import '../../../../logic/reporting/reportingstate.dart';

import '../../widgets/pagination_loader_widget.dart';
import '../header_filters.dart';

class AnnualReportTable extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const AnnualReportTable({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportingCubit, ReportingState>(
      builder: (context, state) {
        final cubit = context.read<ReportingCubit>();
        final deviceReports = state.deviceReports;

        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReportingHeaderFilters(
                state: state,
                cubit: cubit,
              ),
              const SizedBox(height: 16),

              // Table Content
              Expanded(
                child: state.isLoadingDeviceReports
                    ? const Center(child: AppIndicator())
                    : (state.selectedSN == null || deviceReports.isEmpty)
                        ? Center(
                            child: Text(
                                state.selectedSN == null
                                    ? StringKeys.selectDeviceSn
                                    : StringKeys.noDataFound,
                                style: AppStyles.body()),
                          )
                        : Column(
                            children: [
                              Expanded(
                                child: ListingTable(
                                  scrollController: cubit.scrollController,
                                  headerColor: const Color(0xffFAFAFA),
                                  columns: [
                                    ListingColumn(title: _title(title: StringKeys.timeStamp)),
                                    ListingColumn(
                                        title: _title(
                                      title: StringKeys.sn,
                                  
                                    )),
                                    ListingColumn(
                                        title: _title(
                                      title: StringKeys.production,
                                      
                                    )),
                                    ListingColumn(
                                        title: _title(
                                      title: StringKeys.powerGrid,
                                    
                                    )),
                                    ListingColumn(
                                        title: _title(
                                      title: StringKeys.powerBattery,
                                    
                                    )),
                                    ListingColumn(
                                        title: _title(
                                      title: StringKeys.epsLoad,
                                    
                                    )),
                                    ListingColumn(
                                        title: _title(
                                      title: StringKeys.couplePower,
                                     
                                    )),
                                    ListingColumn(
                                        title: _title(
                                      title: StringKeys.directConsumed,
                                     
                                    )),
                                    ListingColumn(
                                        title: _title(
                                      title: StringKeys.consumption,
                                   
                                    )),
                                    ListingColumn(
                                        title: _title(
                                      title: StringKeys.soc,
                                      
                                    )),
                                  ],
                                  rows: deviceReports.map((report) {
                                    return ListingRow(cells: [
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle: report.inTime ?? '-',
                                      )),
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle: report.sn ?? '-',
                                      )),
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle: report.production.toString(),
                                      )),
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle: ConversionUtils.formatPower(
                                            report.powerGrid),
                                      )),
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle: ConversionUtils.formatPower(
                                            report.powerBattery),
                                      )),
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle: conversionUtils
                                            .formatReportValue(report.epsload),
                                      )),
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle: conversionUtils
                                            .formatReportValue(report.couple),
                                      )),
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle:
                                            conversionUtils.formatReportValue(
                                                report.consumedDirectly),
                                      )),
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle:
                                            conversionUtils.formatReportValue(
                                                report.consumption),
                                      )),
                                      ListingCell(
                                          child: _subTitle(
                                        subTitle: (report.soc ?? 0).toString(),
                                      )),
                                    ]);
                                  }).toList(),
                                ),
                              ),
                              if (state.isPaginationLoading)
                                PaginationReportLoaderWidget(),
                              if (state.hasReachedMax &&
                                  deviceReports.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Text(
                                      '${StringKeys.allReportLoaded} (${deviceReports.length} ${StringKeys.total})',
                                      style: AppStyles.body()),
                                ),
                            ],
                          ),
              ),
            ],
          ),
        );
      },
    );
  }

  Text _title({required String title}) => Text(
        title,
        style: AppStyles.body2(),
           maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
           Text _subTitle({required String subTitle}) => Text(
        subTitle,
        style: AppStyles.body3(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
}
