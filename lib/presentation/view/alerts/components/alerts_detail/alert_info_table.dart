import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_status_chip.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../../core/styles/theme/app_color.dart';

class AlertInfoTable extends StatelessWidget {
  const AlertInfoTable({super.key});

  @override
  Widget build(BuildContext context) {
    return ListingTable(
      columns: [
        ListingColumn(title: Text(StringKeys.alarmCodeText, style: rowHeaderStyle)),
        ListingColumn(title: Text(StringKeys.statusText, style: rowHeaderStyle)),
        ListingColumn(title: Text(StringKeys.sntext , style: rowHeaderStyle)),
        ListingColumn(title: Text(StringKeys.deviceTypeText , style: rowHeaderStyle)),
        ListingColumn(title: Text(StringKeys.plantNameText, style: rowHeaderStyle)),
        ListingColumn(title: Text(StringKeys.alerttimetext , style: rowHeaderStyle)),
        ListingColumn(title: Text(StringKeys.installerText, style: rowHeaderStyle)),
      ],
      rows: [
        ListingRow(
          cells: [
            ListingCell(
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFF3CD),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.warning,
                      size: 14,
                      color: Color(0xFFFF9500),
                    ),
                  ),
                  const Gap(8),
                  const Text(
                    "B4",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            ListingCell(
              child: EliosStatusChip(
                color: AppColors.primary,
                title: StringKeys.warningText,
              ),
            ),
            ListingCell(
              child: Text(
                "103120124321021",
                style: rowCellStyle,
              ),
            ),
            ListingCell(
              child: Text(
                "Inverter",
                style: rowCellStyle,
              ),
            ),
            ListingCell(
              child: Text(
                "James Anderson",
                style: rowCellStyle,
              ),
            ),
            ListingCell(
              child: Text(
                "2025-06-12 7:03:04",
                style: rowCellStyle,
              ),
            ),
            ListingCell(
              child: Text(
                "Adeel Khan",
                style: rowCellStyle,
              ),
            ),
          ],
        ),
      ],
    );
  }

  static TextStyle get rowHeaderStyle => const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color(0xff232323),
      );

  static TextStyle get rowCellStyle => TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.primary,
      );
}
