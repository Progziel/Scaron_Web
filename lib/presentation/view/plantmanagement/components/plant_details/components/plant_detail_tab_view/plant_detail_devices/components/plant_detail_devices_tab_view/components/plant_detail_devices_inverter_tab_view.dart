import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:flutter/material.dart';

import '../../../../../../../../../../../core/widgets/listing_table/listing_column.dart';

class PlantDetailDevicesInverterTabView extends StatelessWidget {
  const PlantDetailDevicesInverterTabView({super.key});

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
