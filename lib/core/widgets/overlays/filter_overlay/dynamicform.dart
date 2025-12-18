// Examples showing how to use FormRowConfig with your EliosDropdown and SettingsTextField components

import 'package:elios_app/core/widgets/overlays/filter_overlay/dd.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../utils/app_logger_util.dart';

// Complete example configurations using your components
class FilterConfigExamples {
  
  // 1. Alert Filter using your components
  static DynamicFormConfig alertFilterConfig({
    VoidCallback? onReset,
    VoidCallback? onApply,
  }) {
    return DynamicFormConfig(
      title: "Alert Filter",
      onReset: onReset,
      onApply: onApply,
      rows: [
        // Single dropdown in a row
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "alarm_code",
            label: "Alarm Code",
            items: ["Code001", "Code002", "Code003", "Code004"],
            getLabel: (item) => item,
            hintText: "Select alarm code",
          ),
        ]),
        
        // Toggle buttons row
        FormRowConfig(fields: [
          ToggleButtonsConfig(
            key: "working_state",
            label: "Working State",
            options: ["Alarm", "Normal"],
          ),
        ]),
        
        // Single text field row
        FormRowConfig(fields: [
          TextFieldConfig(
            key: "select_date",
            label: "Select Date",
            hint: "dd/mm/yyyy",
            keyboardType: TextInputType.datetime,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9/]')),
            ],
          ),
        ]), 
        
        // Two text fields in one row (time range)
        FormRowConfig(fields: [
          TextFieldConfig(
            key: "select_time_from",
            label: "From Time",
            hint: "00:00",
            keyboardType: TextInputType.datetime,
            flex: 1,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9:]')),
            ],
          ),
          TextFieldConfig(
            key: "select_time_to",
            label: "To Time", 
            hint: "00:00",
            keyboardType: TextInputType.datetime,
            flex: 1,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9:]')),
            ],
          ),
        ]),
      ],
    );
  }

  // 2. Plant Filter using your components
  static DynamicFormConfig plantFilterConfig({
    VoidCallback? onReset,
    VoidCallback? onApply,
  }) {
    return DynamicFormConfig(
      title: "Plant Filter",
      onReset: onReset,
      onApply: onApply,
      rows: [
        // Location dropdown
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "location",
            label: "Location",
            items: ["Location A", "Location B", "Location C", "Location D"],
            getLabel: (item) => item,
            hintText: "Select Location",
          ),
        ]),
        
        // Status dropdown
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "status",
            label: "Status",
            items: ["Active", "Inactive", "Maintenance", "Error"],
            getLabel: (item) => item,
            hintText: "Select status",
          ),
        ]),
        
        // Capacity range fields
        FormRowConfig(fields: [
          RangeFieldsConfig(
            key: "capacity",
            label: "Capacity Range",
            suffix: "kWp",
            minLabel: "Min",
            maxLabel: "Max",
            minHint: "0",
            maxHint: "1000",
            keyboardType: TextInputType.number,
          ),
        ]),
      ],
    );
  }

  // 3. Device Filter with mixed field types
  static DynamicFormConfig deviceFilterConfig({
    VoidCallback? onReset,
    VoidCallback? onApply,
  }) {
    return DynamicFormConfig(
      title: "Device Filter",
      onReset: onReset,
      onApply: onApply,
      rows: [
        // Device type and manufacturer in one row
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "device_type",
            label: "Device Type",
            items: ["Inverter", "Battery", "Solar Panel", "Sensor"],
            getLabel: (item) => item,
            hintText: "Select type",
            flex: 2,
          ),
          DropdownFieldConfig<String>(
            key: "manufacturer",
            label: "Manufacturer",
            items: ["Huawei", "SMA", "ABB", "Schneider"],
            getLabel: (item) => item,
            hintText: "Select manufacturer",
            flex: 2,
          ),
        ]),
        
        // Model and serial number in one row
        FormRowConfig(fields: [
          TextFieldConfig(
            key: "model",
            label: "Model",
            hint: "Enter model",
            flex: 1,
          ),
          TextFieldConfig(
            key: "serial_number",
            label: "Serial Number",
            hint: "Enter S/N",
            flex: 1,
          ),
        ]),
        
        // Power range
        FormRowConfig(fields: [
          RangeFieldsConfig(
            key: "power",
            label: "Power Range",
            suffix: "kW",
            keyboardType: TextInputType.number,
          ),
        ]),
        
        // Installation date range
        FormRowConfig(fields: [
          TextFieldConfig(
            key: "install_date_from",
            label: "Installed From",
            hint: "dd/mm/yyyy",
            keyboardType: TextInputType.datetime,
            flex: 1,
          ),
          TextFieldConfig(
            key: "install_date_to",
            label: "Installed To",
            hint: "dd/mm/yyyy", 
            keyboardType: TextInputType.datetime,
            flex: 1,
          ),
        ]),
      ],
    );
  }

  // 4. Advanced reporting filter
  static DynamicFormConfig reportingFilterConfig({
    VoidCallback? onReset,
    VoidCallback? onApply,
  }) {
    return DynamicFormConfig(
      title: "Reporting Filter",
      onReset: onReset,
      onApply: onApply,
      rows: [
        // Report type and period in one row
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "report_type",
            label: "Report Type",
            items: ["Energy", "Performance", "Maintenance", "Financial"],
            getLabel: (item) => item,
            hintText: "Select report type",
            flex: 2,
          ),
          DropdownFieldConfig<String>(
            key: "period",
            label: "Period",
            items: ["Daily", "Weekly", "Monthly", "Yearly"],
            getLabel: (item) => item,
            hintText: "Select period",
            flex: 1,
          ),
        ]),
        
        // Date range
        FormRowConfig(fields: [
          TextFieldConfig(
            key: "start_date",
            label: "Start Date",
            hint: "dd/mm/yyyy",
            keyboardType: TextInputType.datetime,
            flex: 1,
          ),
          TextFieldConfig(
            key: "end_date",
            label: "End Date",
            hint: "dd/mm/yyyy",
            keyboardType: TextInputType.datetime,
            flex: 1,
          ),
        ]),
        
        // Export format and language
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "format",
            label: "Export Format",
            items: ["PDF", "Excel", "CSV", "JSON"],
            getLabel: (item) => item,
            hintText: "Select format",
            flex: 1,
          ),
          DropdownFieldConfig<String>(
            key: "language",
            label: "Language",
            items: ["English", "Arabic", "French"],
            getLabel: (item) => item,
            hintText: "Select language",
            flex: 1,
          ),
        ]),
        
        // Include charts toggle
        FormRowConfig(fields: [
          ToggleButtonsConfig(
            key: "include_charts",
            label: "Include Charts",
            options: ["Yes", "No"],
          ),
        ]),
      ],
    );
  }

  // 5. User management filter
  static DynamicFormConfig userFilterConfig({
    VoidCallback? onReset,
    VoidCallback? onApply,
  }) {
    return DynamicFormConfig(
      title: "User Filter",
      onReset: onReset,
      onApply: onApply,
      rows: [
        // Name search
        FormRowConfig(fields: [
          TextFieldConfig(
            key: "name_search",
            label: "Search by Name",
            hint: "Enter name or email",
            keyboardType: TextInputType.text,
          ),
        ]),
        
        // Role and status in one row
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "role",
            label: "Role",
            items: ["Admin", "Manager", "Operator", "Viewer"],
            getLabel: (item) => item,
            hintText: "Select role",
            flex: 1,
          ),
          DropdownFieldConfig<String>(
            key: "status",
            label: "Account Status", 
            items: ["Active", "Inactive", "Suspended", "Pending"],
            getLabel: (item) => item,
            hintText: "Select status",
            flex: 1,
          ),
        ]),
        
        // Department and location
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "department",
            label: "Department",
            items: ["Operations", "Maintenance", "Management", "IT"],
            getLabel: (item) => item,
            hintText: "Select department",
            flex: 1,
          ),
          DropdownFieldConfig<String>(
            key: "location",
            label: "Location",
            items: ["HQ", "Plant A", "Plant B", "Remote"],
            getLabel: (item) => item,
            hintText: "Select location",
            flex: 1,
          ),
        ]),
        
        // Last login date range
        FormRowConfig(fields: [
          TextFieldConfig(
            key: "last_login_from",
            label: "Last Login From",
            hint: "dd/mm/yyyy",
            keyboardType: TextInputType.datetime,
            flex: 1,
          ),
          TextFieldConfig(
            key: "last_login_to",
            label: "Last Login To",
            hint: "dd/mm/yyyy",
            keyboardType: TextInputType.datetime,
            flex: 1,
          ),
        ]),
      ],
    );
  }
}

// Usage examples in your screens
class ScreenExamples extends StatefulWidget {
  @override
  _ScreenExamplesState createState() => _ScreenExamplesState();
}

class _ScreenExamplesState extends State<ScreenExamples> {
  Map<String, dynamic> alertFilters = {};
  Map<String, dynamic> plantFilters = {};
  Map<String, dynamic> deviceFilters = {};

  void showAlertFilter() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: DynamicFormBuilder(
          config: FilterConfigExamples.alertFilterConfig(
            onReset: () {
              setState(() {
                alertFilters.clear();
              });
              Navigator.pop(context);
            },
            onApply: () {
              // Apply alert filters
               AppLogger.info("Alert filters applied: $alertFilters");
              Navigator.pop(context);
            },
          ),
          onFieldChanged: (key, value) {
            setState(() {
              alertFilters[key] = value;
            });
          },
          initialValues: alertFilters,
        ),
      ),
    );
  }

  void showPlantFilter() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: DynamicFormBuilder(
          config: FilterConfigExamples.plantFilterConfig(
            onReset: () {
              setState(() {
                plantFilters.clear();
              });
              Navigator.pop(context);
            },
            onApply: () {
              // Apply plant filters
               AppLogger.info("Plant filters applied: $plantFilters");
              Navigator.pop(context);
            },
          ),
          onFieldChanged: (key, value) {
            setState(() {
              plantFilters[key] = value;
            });
          },
          initialValues: plantFilters,
        ),
      ),
    );
  }

  void showDeviceFilter() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: DynamicFormBuilder(
          config: FilterConfigExamples.deviceFilterConfig(
            onReset: () {
              setState(() {
                deviceFilters.clear();
              });
              Navigator.pop(context);
            },
            onApply: () {
              // Apply device filters
               AppLogger.info("Device filters applied: $deviceFilters");
              Navigator.pop(context);
            },
          ),
          onFieldChanged: (key, value) {
            setState(() {
              deviceFilters[key] = value;
            });
          },
          initialValues: deviceFilters,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Filter Examples")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: showAlertFilter,
              child: const Text("Show Alert Filter"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: showPlantFilter,
              child: const Text("Show Plant Filter"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: showDeviceFilter,
              child: const Text("Show Device Filter"),
            ),
            
            // Display current filter values
            const SizedBox(height: 32),
            if (alertFilters.isNotEmpty) ...[
              const Text("Alert Filters:", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(alertFilters.toString()),
              const SizedBox(height: 16),
            ],
            if (plantFilters.isNotEmpty) ...[
              const Text("Plant Filters:", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(plantFilters.toString()),
              const SizedBox(height: 16),
            ],
            if (deviceFilters.isNotEmpty) ...[
              const Text("Device Filters:", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(deviceFilters.toString()),
            ],
          ],
        ),
      ),
    );
  }
}