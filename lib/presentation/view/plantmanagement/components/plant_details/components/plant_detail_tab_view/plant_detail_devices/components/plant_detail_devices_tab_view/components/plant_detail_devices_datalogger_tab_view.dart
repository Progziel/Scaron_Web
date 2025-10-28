import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';

import '../../../../../../../../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../../../../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../../../../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../../../../../../../../core/widgets/listing_table/listing_table.dart';

class PlantDetailDevicesDataloggerTabView extends StatelessWidget {
  const PlantDetailDevicesDataloggerTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListingTable(
      headerColor: Color(0xffF9F9F9),
      columns: [
      ListingColumn(title: Text(StringKeys.deviceIdText)),
        ListingColumn(title: Text(StringKeys.deviceNameText)),
        ListingColumn(title: Text(StringKeys.deviceTypeText)),
        ListingColumn(title: Text(StringKeys.deviceTypeText)),
        ListingColumn(title: Text(StringKeys.devicelocation)),
        ListingColumn(title: Text(StringKeys.deviceHealthText)),
      ],
      rows: List.generate(10, (index) {
        return ListingRow(
          cells: [
            ListingCell(
              child: Text("${index + 1}"),
            ),
            ListingCell(
              child: Text("${StringKeys.device}${index + 1}"),
            ),
            ListingCell(
              child: Text("${StringKeys.device} ${index + 1}"),
            ),
            ListingCell(
              child: Text("${StringKeys.device} ${index + 1}"),
            ),
            ListingCell(
              child: Text("${StringKeys.device} ${index + 1}"),
            ),
            ListingCell(
              child: Text("${StringKeys.device} ${index + 1}"),
            ),
          ],
        );
      }),
    );
  }
}
