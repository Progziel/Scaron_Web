import 'package:flutter/material.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/reportings/components/reporting_table_header.dart';
import '../../../../../core/utils/utils.dart';
import '../../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../../core/widgets/listing_table/listing_table.dart';

class AnnualReportTable extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const AnnualReportTable({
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
                ? const Center(child: Text('No annual records found'))
                : ListingTable(
                    headerColor: const Color(0xffFAFAFA),
                    columns:  [
                      ListingColumn(title: Text("Month", style: headingStyle)),
                      ListingColumn(title: Text("SN number", style: headingStyle)),
                      ListingColumn(title: Text("Monthly yield (kWh)", style: headingStyle)),
                      ListingColumn(title: Text("Monthly full Load Hours", style: headingStyle)),
                      ListingColumn(title: Text("Energy to grid(kWh)", style: headingStyle)),
                      ListingColumn(title: Text("Energy From grid (kWh)", style: headingStyle)),
                      ListingColumn(title: Text("Charge( kWh)", style: headingStyle)),
                      ListingColumn(title: Text("Discharge (kWh)", style: headingStyle)),
                      ListingColumn(title: Text("Consumed (kWh)", style: headingStyle)),
                      ListingColumn(title: Text("PV (kWh)", style: headingStyle)),
                    ],
                    rows: data.map((report) {
                      return ListingRow(cells: [
                        ListingCell(child: Text(report['month']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['sn']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['monthlyYield']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['fullLoadHours']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['energyToGrid']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['energyFromGrid']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['charge']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['discharge']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['consumed']?.toString() ?? '-', style: cellStyle)),
                        ListingCell(child: Text(report['pv']?.toString() ?? '-', style: cellStyle)),
                      ]);
                    }).toList(),
                  ),
          ),
        ],
      ),
    );
  }
}
