import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/elios_status_chip.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/overlays/column_overlay/column_overlay.dart';
import 'package:elios_app/core/widgets/overlays/filter_overlay/user_filter.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_model.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_cubit.dart';
import 'package:elios_app/presentation/logic/alerts/dashboard_alert_state.dart';
import 'package:elios_app/data/models/alerts_model/alert_model.dart';


class AlertsTable extends StatefulWidget {
  const AlertsTable({super.key});

  @override
  State<AlertsTable> createState() => _AlertsTableState();
}

class _AlertsTableState extends State<AlertsTable> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // DashboardAlertCubit automatically loads alerts in constructor
  }

  List<AlertModel> get filteredAlerts {
    final state = context.read<DashboardAlertCubit>().state;
    List<AlertModel> filtered = state.alerts;

    // Search is handled by the API, so we just return the alerts
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardAlertCubit, DashboardAlertState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                children: [
                  Text(
                   StringKeys.alertsListText,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4A4A68),
                      fontSize: 20,
                    ),
                  ),
                  Spacer(),
                  SizedBox(
                    width: 300,
                    child: EliosSearchField(
                      controller: searchController,
                      onChanged: (value) {
                        context.read<DashboardAlertCubit>().search(value);
                      },
                    ),
                  ),
                  const Gap(10),
                  ColumnOverlay(
                    onColumnsChanged: (cols) {},
                    columns: [
                      ColumnModel(name: StringKeys.timeStampText),
                      ColumnModel(name:StringKeys.sntext),
                      ColumnModel(name: StringKeys.deviceTypeText),
                      ColumnModel(name: StringKeys.plantNameText),
                      ColumnModel(name: StringKeys.userNameText),
                      ColumnModel(name: StringKeys.alarmDetailsText),
                      ColumnModel(name: StringKeys.statusText),
                      ColumnModel(name:StringKeys.actionsText),
                    ],
                  ),
                  const Gap(10),
                  UserFilter(
                    userRole: UserRole.admin, // Default role, can be adjusted
                    isAlertFilter: true, 
                  ),
                  const Gap(20),
                ],
              ),
              const SizedBox(height: 12),

              // Table
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: filteredAlerts.isEmpty && state.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : filteredAlerts.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.notifications_none_outlined,
                                        size: 64,
                                        color: Colors.grey[400],
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        "No alerts found",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey[600],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListingTable(
                                  scrollController: context.read<DashboardAlertCubit>().scrollController,
                                  headerColor: const Color(0xffFAFAFA),
                                  columns: [
                    ListingColumn(
                        title: Text(StringKeys.timeStampText, style: headingStyle)),
                    ListingColumn(title: Text(StringKeys.sntext, style: headingStyle)),
                    ListingColumn(
                        title: Text(StringKeys.deviceTypeText, style: headingStyle)),
                    ListingColumn(
                        title: Text(StringKeys.plantNameText, style: headingStyle)),
                    ListingColumn(
                        title: Text(StringKeys.userNameText, style: headingStyle)),
                     ListingColumn(
                        title: Text(StringKeys.alarmDetailsText, style: headingStyle)),
                  
                    ListingColumn(
                        title: Text(StringKeys.statusText, style: headingStyle)),
                    ListingColumn(title: Text(StringKeys.actionsText, style: headingStyle)),
                  ],
                  rows: filteredAlerts.map((alert) {

                    return ListingRow(
                      onTap: () {
                        AppNavigation.pushNamed(RouteName.alertDetail);
                      },
                      cells: [
                        ListingCell(
                            child: Text(alert.time, style: cellStyle)),
                        ListingCell(child: Text(alert.goodsID, style: cellStyle)),
                        ListingCell(
                            child: Text(alert.modelName, style: cellStyle)),
                        ListingCell(
                            child: Text(alert.plantName ?? 'N/A', style: cellStyle)),
                        ListingCell(
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundImage: AssetImage(AppImages.dummyUser),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  alert.memberID,
                                  style: cellStyle,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ListingCell(
                            child: Text(alert.errorCode, style: cellStyle)),
                        ListingCell(
                          child: EliosStatusChip(
                            title: alert.status,
                            color: alert.status.toLowerCase() == 'active'
                                ? Colors.red
                                : Colors.green,
                          ),
                        ),
                        ListingCell(
                          child: FittedBox(
                            child: CustomButton(
                              onTap: () {
                                AppNavigation.pushNamed(RouteName.alertDetail);
                              },
                              title: StringKeys.viewText,
                              borderRadius: 8,
                              backgroundColor:
                                  const Color(0xffEF7B00).withOpacity(0.15),
                              textColor: AppColors.primary,
                              trailing: EliosPngAsset(
                                  image: AppImages.arrowRight, height: 12),
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                                ),
                    ),
                    // Pagination loading indicator
                    if (state.isLoading && filteredAlerts.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Loading more alerts...',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    // Show "No more alerts" when reached max
                    if (state.hasReachedMax && filteredAlerts.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'All alerts loaded',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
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
}

// Alias for backward compatibility
class AlertTable extends AlertsTable {
  const AlertTable({super.key});
}
