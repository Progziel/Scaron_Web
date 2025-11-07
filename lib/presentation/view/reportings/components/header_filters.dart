import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';

import '../../../../core/styles/app_styles.dart';
import '../../../../core/widgets/elios_dropdown.dart';
import '../../../logic/reporting/reportingcubit.dart';
import '../../../logic/reporting/reportingstate.dart';
import '../widgets/filter_dialog_widget.dart';

class ReportingHeaderFilters extends StatelessWidget {
  final ReportingState state;
  final ReportingCubit cubit;
  const ReportingHeaderFilters(
      {super.key, required this.state, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return // Header Row
        Row(
      children: [
        Text(StringKeys.deviceReport, style: AppStyles.body()),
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
              final formattedDate =
                  '${date.year}-${date.month.toString().padLeft(2, '0')}';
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
    );
  }
}

void _showFilterDialog(
    BuildContext context, ReportingState state, ReportingCubit cubit) {
  showDialog(
      context: context,
      builder: (context) => FilterDialogWidget(
            state: state,
            cubit: cubit,
          ));
}
