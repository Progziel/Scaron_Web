import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/core/widgets/overlays/filter_overlay/user_filter.dart' show UserFilter;
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_model.dart';
import 'package:elios_app/core/widgets/overlays/reporting/reports_device_overlay/reporting_device_overlay.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/widgets/elios_search_field.dart';
import '../../../../core/widgets/overlays/column_overlay/column_overlay.dart';


class ReportingTableHeader extends StatelessWidget {
  const ReportingTableHeader({
    super.key,
    required this.onChanged,
    required this.onDevicesChanged,
    required this.onColumnChanged,
    required this.onFiltersChanged,
  });
  final void Function(String) onChanged;
  final void Function(List<DeviceModel>) onDevicesChanged;
  final void Function(List<ColumnModel>) onColumnChanged;
  final void Function(Map<String, dynamic>) onFiltersChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Device Report",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
        ),
        EliosResponsiveness(mobile: SizedBox(width: 20), desktop: Spacer()),
        SizedBox(
          width: 300,
          child: EliosSearchField(
            onChanged: (value) {},
          ),
        ),
        Gap(10),
        ReportingDeviceOverlay(onDevicesChanged: onDevicesChanged),
        Gap(10),
        ColumnOverlay(onColumnsChanged: onColumnChanged),
        Gap(10),
        //  DynamicFormConfig(
        //   filterContext: FilterContext.reporting,
        //   userRole: UserRole.admin,
        //   onFiltersChanged: onFiltersChanged,
        // ),
        UserFilter(userRole: UserRole.admin, isReportingFilter: true)
      ],
    );
  }
}
