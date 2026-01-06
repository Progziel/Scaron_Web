import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../../../core/widgets/app_indicator.dart';
import '../../../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../../../core/widgets/no_data_widget.dart';
import '../../../../../../navigation/app_navigation.dart';
import '../../../../../../navigation/route_name.dart';
import '../../../../../logic/plant_management/plant_alerts/plant_alert_cubit.dart';
import '../../../../../logic/plant_management/plant_alerts/plant_alert_state.dart';

class PlantDetailAlerts extends StatelessWidget {
  const PlantDetailAlerts(
      {super.key, required this.autoId, required this.email});
  final String autoId;
  final String email;

  @override
  Widget build(BuildContext context) {
    final searchController = TextEditingController();
    return BlocProvider(
        create: (context) {
          final cubit = PlantAlertsCubit();
          cubit.fetchAlerts(
            memberId: email,
            autoGroupId: autoId,
            selectType: '1',
          );
          return cubit;
        },
        child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: searchController,
            builder: (context, searchValue, child) {
              return BlocBuilder<PlantAlertsCubit, PlantAlertsState>(
                  builder: (context, state) {
                if (state.isLoading) {
                  return Center(child: AppIndicator());
                }
                if (state.error != null) {
                  return NoDataWidget(
                    onTap: () {
                      context.read<PlantAlertsCubit>().fetchAlerts(
                            memberId: email,
                            autoGroupId: autoId,
                            selectType: '',
                          );
                    },
                  );
                }
                final filteredAlerts = state.alerts
                    .where(
                      (alert) =>
                          alert.modelName.toLowerCase().contains(
                                searchValue.text.toLowerCase(),
                              ) ||
                          alert.goodsName.toLowerCase().contains(
                                searchValue.text.toLowerCase(),
                              ) ||
                          alert.errorCode.toLowerCase().contains(
                                searchValue.text.toLowerCase(),
                              ),
                    )
                    .toList();

                return EliosContainerLayout(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row(
                      //   children: [
                      //     Text(StringKeys.deviceAlerts),
                      //     Spacer(),
                      //     SizedBox(
                      //       width: 400,
                      //       child: EliosSearchField(
                      //         onChanged: (val) {},
                      //       ),
                      //     ),
                      //     Gap(10),
                      //     EliosDateRangePicker(
                      //       xAxis: -100,
                      //       onDateRangeSelected: (startDate, endData) {},
                      //     ),
                      //     Gap(10),
                      //     UserFilter(
                      //       userRole: UserRole.admin, // Default role, can be adjusted
                      //       isDashboardFilter: true,
                      //     ),
                      //     Gap(10),
                      //   ],
                      // ),
                      Gap(10),
                      Expanded(
                        child: ListingTable(
                          headerColor: const Color(0xffF9F9F9),
                          columns: [
                            ListingColumn(title: Text(StringKeys.id)),
                            ListingColumn(title: Text(StringKeys.plantName)),
                            ListingColumn(title: Text(StringKeys.time)),
                            ListingColumn(title: Text(StringKeys.errorCode)),
                            ListingColumn(title: Text(StringKeys.modelName)),
                          ],
                          rows: List.generate(filteredAlerts.length, (index) {
                            final data = filteredAlerts[index];
                            return ListingRow(
                              onTap: () {
                                AppNavigation.pushNamed(RouteName.alertDetail);
                              },
                              cells: [
                                ListingCell(
                                  child: Text(data.goodsID),
                                ),
                                ListingCell(
                                  child: Text(data.plantName ?? ''),
                                ),
                                ListingCell(
                                  child: Text(data.time),
                                ),
                                ListingCell(
                                  child: Text(data.errorCode),
                                ),
                                ListingCell(
                                  child: Text(data.modelName),
                                ),
                              ],
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                );
              });
            }));
  }
}
