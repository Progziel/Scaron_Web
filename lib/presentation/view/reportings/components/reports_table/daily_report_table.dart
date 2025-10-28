import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/reportings/components/reporting_table_header.dart';
import '../../../../../core/utils/utils.dart';
import '../../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../../core/widgets/listing_table/listing_table.dart';

class DailyReportTable extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const DailyReportTable({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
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
          EliosResponsiveness(
            mobile: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ReportingTableHeader(
                onChanged: (value) {},
                onDevicesChanged: (devices) {},
                onColumnChanged: (columns) {},
                onFiltersChanged: (filters) {},
              ),
            ),
            desktop: ReportingTableHeader(
              onChanged: (value) {},
              onDevicesChanged: (devices) {},
              onColumnChanged: (columns) {},
              onFiltersChanged: (filters) {},
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: data.isEmpty
                ? const Center(child: Text('No daily records found'))
                : ListingTable(
                    headerColor: const Color(0xffFAFAFA),
                    columns:  [
                      ListingColumn(title: Text(StringKeys.timeText, style: headingStyle)),
                      ListingColumn(title: Text(StringKeys.snNumberText, style: headingStyle)),
                      ListingColumn(title: Text(StringKeys.alarmCodeText, style: headingStyle)),
                      ListingColumn(title: Text(StringKeys.workingStateText, style: headingStyle)),
                      ListingColumn(
                          title: Text(StringKeys.dcPowertext, style: headingStyle)),
                      ListingColumn(
                          title: Text(StringKeys.totalPowertext, style: headingStyle)),
                      ListingColumn(title: Text(StringKeys.batterySocText, style: headingStyle)),
                      ListingColumn(title: Text(StringKeys.batteryStateText, style: headingStyle)),
                      ListingColumn(title: Text(StringKeys.batteryEneryText, style: headingStyle)),
                      ListingColumn(title: Text("${StringKeys.batteryTotalCostText} \$", style: headingStyle)),
                    ],
                    rows: data.map((report) {
                      return ListingRow(cells: [
                        ListingCell(child: Text(report['time']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['sn']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['alarmCode']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['workingState']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['dcPower']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['totalPower']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['soc']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['batteryState']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['totalEnergy']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['totalCost']?.toString() ?? '-', style: cellStyle)),
                      ]);
                    }).toList(),
                  ),
          ),
        ],
      ),
    );
  }
}
