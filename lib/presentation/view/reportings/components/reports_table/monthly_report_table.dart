import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/utils.dart';
import '../../../../../core/widgets/listing_table/listing_cell.dart';
import '../../../../../core/widgets/listing_table/listing_column.dart';
import '../../../../../core/widgets/listing_table/listing_row.dart';
import '../../../../../core/widgets/listing_table/listing_table.dart';
import '../../../../../core/widgets/elios_dropdown.dart';
import '../../../../logic/reporting/reportingcubit.dart';
import '../../../../logic/reporting/reportingstate.dart';

class MonthlyReportTable extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const MonthlyReportTable({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportingCubit, ReportingState>(
      builder: (context, state) {
        final cubit = context.read<ReportingCubit>();
        final deviceReports = state.deviceReports;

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
              // Header Row
              Row(
                children: [
                  const Text(
                    'Device Report',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  
                  // Device Selector Dropdown
                  SizedBox(
                    width: 200,
                    child: EliosDropdown<String>(
                      items: state.deviceSNList,
                      selectedItem: state.selectedSN,
                      hintText: 'Select SN', // ✅ SHOW "Select SN" BY DEFAULT
                      getLabel: (sn) => sn,
                      onItemSelected: (sn) {
                        if (sn != null) cubit.selectDevice(sn);
                      },
                      height: 48,
                    ),
                  ),
                  const SizedBox(width: 8),
                  
                  // Calendar/Date Icon
                  IconButton(
                    onPressed: () async {
                      // Parse current selectedDate to set initial date
                      DateTime initialDate = DateTime.now();
                      try {
                        // If selectedDate is in YYYY-MM format, add day 1 for parsing
                        String dateToParse = state.selectedDate;
                        if (dateToParse.length == 7 && dateToParse.contains('-')) {
                          // Format: YYYY-MM, add -01 for parsing
                          dateToParse = '$dateToParse-01';
                        }
                        initialDate = DateTime.parse(dateToParse);
                      } catch (e) {
                        // If parsing fails, use current date
                        initialDate = DateTime.now();
                      }
                      
                      final date = await showDatePicker(
                        context: context,
                        initialDate: initialDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                      );
                      if (date != null) {
                        // Format as YYYY-MM for monthly reports
                        final formattedDate = '${date.year}-${date.month.toString().padLeft(2, '0')}';
                        cubit.selectDate(formattedDate);
                      }
                    },
                    icon: const Icon(Icons.calendar_today, size: 20),
                    tooltip: 'Select Date: ${state.selectedDate}',
                  ),
                  const SizedBox(width: 8),
                  
                  // Filter Icon
                  IconButton(
                    onPressed: () {
                      _showFilterDialog(context, state, cubit);
                    },
                    icon: const Icon(Icons.tune, size: 20),
                    tooltip: 'Filter',
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Table Content
              Expanded(
                child: state.isLoadingDeviceReports
                    ? const Center(child: CircularProgressIndicator())
                    : (state.selectedSN == null || deviceReports.isEmpty)
                        ? Center(
                            child: Text(
                              state.selectedSN == null 
                                  ? 'Please select a device SN to view reports'
                                  : StringKeys.noDataFound,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        : Column(
                            children: [
                              Expanded(
                                child: ListingTable(
                                  scrollController: cubit.scrollController,
                                  headerColor: const Color(0xffFAFAFA),
                                  columns:  [
                                    ListingColumn(title: Text("Date", style: headingStyle)),
                                    ListingColumn(title: Text(StringKeys.snNumberText, style: headingStyle)),
                                    ListingColumn(title: Text("Daily Yield (kWh)", style: headingStyle)),
                                    ListingColumn(title: Text("Load Hours", style: headingStyle)),
                                    ListingColumn(title: Text("Energy to Grid", style: headingStyle)),
                                    ListingColumn(title: Text("Energy From Grid (kWh)", style: headingStyle)),
                                    ListingColumn(title: Text("Charge( kWh)", style: headingStyle)),
                                    ListingColumn(title: Text("Discharge (kWh)", style: headingStyle)),
                                    ListingColumn(title: Text("Consumed (kWh)", style: headingStyle)),
                                    ListingColumn(title: Text("PV (kWh)", style: headingStyle)),
                                  ],
                                  rows: deviceReports.map((report) {
                                    return ListingRow(cells: [
                                      ListingCell(child: Text(report.inTime ?? '-', style: cellStyle)),
                                      ListingCell(child: Text(report.sn ?? '-', style: cellStyle)),
                                      ListingCell(child: Text(_formatValue(report.production), style: cellStyle)),
                                      ListingCell(child: Text('-', style: cellStyle)), // Load Hours
                                      ListingCell(child: Text(_formatValue(report.powerGrid), style: cellStyle)),
                                      ListingCell(child: Text('-', style: cellStyle)), // Energy From Grid
                                      ListingCell(child: Text('-', style: cellStyle)), // Charge
                                      ListingCell(child: Text('-', style: cellStyle)), // Discharge
                                      ListingCell(child: Text(_formatValue(report.consumption), style: cellStyle)),
                                      ListingCell(child: Text('-', style: cellStyle)), // PV
                                    ]);
                                  }).toList(),
                                ),
                              ),
                              // ✅ PAGINATION LOADING INDICATOR
                              if (state.isPaginationLoading)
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
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        'Loading more reports...',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              // ✅ SHOW "NO MORE DATA" WHEN REACHED MAX
                              if (state.hasReachedMax && deviceReports.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Text(
                                    'All reports loaded (${deviceReports.length} total)',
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
  
  void _showFilterDialog(BuildContext context, ReportingState state, ReportingCubit cubit) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Options'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Report Type:'),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'day', label: Text('Day')),
                ButtonSegment(value: 'month', label: Text('Month')),
                ButtonSegment(value: 'year', label: Text('Year')),
              ],
              selected: {state.selectedType},
              onSelectionChanged: (Set<String> selected) {
                cubit.selectType(selected.first);
                Navigator.pop(context);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  String _formatValue(double? value) {
    if (value == null || value == 0) return '-';
    return value.toStringAsFixed(2);
  }
}
