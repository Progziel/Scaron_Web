import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:elios_app/core/widgets/overlays/filter_overlay/user_filter.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';
import '../../../../../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../../../../../core/widgets/overlays/elios_date_picker.dart';
import '../../../../../../../../navigation/app_navigation.dart';
import '../../../../../../../../navigation/route_name.dart';

class PlantDetailAlerts extends StatelessWidget {
  const PlantDetailAlerts({super.key});

  @override
  Widget build(BuildContext context) {
    return EliosContainerLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(StringKeys.deviceAlerts), 
              Spacer(),
              SizedBox(
                width: 400,
                child: EliosSearchField(
                  onChanged: (val) {},
                ),
              ),
              Gap(10),
              EliosDateRangePicker(
                xAxis: -100,
                onDateRangeSelected: (startDate, endData) {},
              ),
              Gap(10),
              UserFilter(
                userRole: UserRole.admin, // Default role, can be adjusted
                isDashboardFilter: true,
              ),
              Gap(10),
            ],
          ),
          Gap(10),
          Expanded(
            child: ListingTable(
              headerColor: const Color(0xffF9F9F9),
              columns: [
                ListingColumn(title: Text(StringKeys.deviceId)), 
                ListingColumn(title: Text(StringKeys.deviceName)), 
                ListingColumn(title: Text(StringKeys.deviceType)), 
                ListingColumn(title: Text(StringKeys.deviceStatus)), 
                ListingColumn(title: Text(StringKeys.deviceLocation)), 
                ListingColumn(title: Text(StringKeys.deviceHealth)), 
              ],
              rows: List.generate(10, (index) {
                return ListingRow(
                  onTap: () {
                    AppNavigation.pushNamed(RouteName.alertDetail);
                  },
                  cells: [
                    ListingCell(
                      child: Text("${index + 1}"),
                    ),
                    ListingCell(
                      child: Text("Device ${index + 1}"),
                    ),
                    ListingCell(
                      child: Text("Device ${index + 1}"),
                    ),
                    ListingCell(
                      child: Text("Device ${index + 1}"),
                    ),
                    ListingCell(
                      child: Text("Device ${index + 1}"),
                    ),
                    ListingCell(
                      child: Text("Device ${index + 1}"),
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}