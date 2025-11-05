import 'package:elios_app/core/widgets/overlays/reporting/components/reports_action_buttons.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_date_field.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_drop_down.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/core/translation/string_keys.dart';

import '../../../utils/app_logger_util.dart'; // Import StringKeys

class UserFilterComponent extends StatefulWidget {
  final VoidCallback onClose;
  final Function(Map<String, dynamic>) onFiltersChanged;
  final UserRole userRole;
  final bool isDashboardFilter;
  final bool isReportingFilter;
  final bool isAlertFilter;

  const UserFilterComponent({
    super.key,
    required this.onClose,
    required this.onFiltersChanged,
    required this.userRole,
    this.isDashboardFilter = false,
    this.isReportingFilter = false,
    this.isAlertFilter = false,
  });

  @override
  State<UserFilterComponent> createState() => _UserFilterComponentState();
}

class _UserFilterComponentState extends State<UserFilterComponent> {
  // Alert filter vars
  String? alertDate;
  String? alertStatus;
  String? alertStartTime;
  String? alertEndTime;

  // Dashboard filter vars
  String? selectedLocation;
  String? selectedPlantStatus;
  String? minCapacity;
  String? maxCapacity;

  // Reporting filter vars
  String? selectedAlarmCode;
  String? selectedWorkingState;
  String? selectedDate;
  String? selectedStartTime;
  String? selectedEndTime;

  // Default filter vars
  String? selectedStatus;
  String? selectedRole;
  String? selectedDepartment;

  final List<String> alertStatuses = ["Open", "Closed", "Acknowledged"];
  final List<String> statuses = ['total', 'online', 'offline', 'faults'];
  final List<String> roles = UserRole.values.map((role) => role.name).toList();
  final List<String> departments = ['IT', 'HR', 'Sales', 'Engineering'];
  final List<String> locations = ['Location 1', 'Location 2', 'Location 3'];
  final List<String> plantStatuses = ['Online', 'Offline', 'Faulty'];
  final List<String> alarmCodes = ['Code 1', 'Code 2', 'Code 3'];
  final List<String> workingStates = ['Alarm', 'Normal'];

  void _selectAlertDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        alertDate = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void _selectAlertTime(bool isStartTime) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      final formatted =
          "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      setState(() {
        if (isStartTime) {
          alertStartTime = formatted;
        } else {
          alertEndTime = formatted;
        }
      });
    }
  }

  void _selectReportingDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        selectedDate = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void _selectReportingTime(bool isStartTime) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      final formatted =
          "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      setState(() {
        if (isStartTime) {
          selectedStartTime = formatted;
        } else {
          selectedEndTime = formatted;
        }
      });
    }
  }

  void _resetFilters() {
    setState(() {
      alertDate = null;
      alertStatus = null;
      alertStartTime = null;
      alertEndTime = null;
      selectedLocation = null;
      selectedPlantStatus = null;
      minCapacity = null;
      maxCapacity = null;
      selectedAlarmCode = null;
      selectedWorkingState = null;
      selectedDate = null;
      selectedStartTime = null;
      selectedEndTime = null;
      selectedStatus = null;
      selectedRole = null;
      selectedDepartment = null;
    });
  }

  void _applyFilters() {
    final filters = widget.isDashboardFilter
        ? {
            'location': selectedLocation,
            'status': selectedPlantStatus,
            'minCapacity': minCapacity,
            'maxCapacity': maxCapacity,
          }
        : widget.isReportingFilter
            ? {
                'alarmCode': selectedAlarmCode,
                'workingState': selectedWorkingState,
                'date': selectedDate,
                'startTime': selectedStartTime,
                'endTime': selectedEndTime,
              }
            : widget.isAlertFilter
                ? {
                    'date': alertDate,
                    'status': alertStatus,
                    'startTime': alertStartTime,
                    'endTime': alertEndTime,
                  }
                : {
                    'status': selectedStatus,
                    'role': selectedRole,
                    'assignUnder': selectedDepartment,
                  };

     AppLogger.info('Applying filters: $filters'); // Debug log
    widget.onFiltersChanged(filters);
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints:
          BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.7),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(StringKeys.filter,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
                const Spacer(),
                GestureDetector(
                  onTap: _resetFilters,
                  child: Text(StringKeys.reset,
                      style: const TextStyle(fontSize: 14, color: Colors.grey)),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    if (widget.isAlertFilter) ...[
                      ReportsDateField(
                        label: StringKeys.selectDate,
                        value: alertDate,
                        onTap: _selectAlertDate,
                        hintText: "dd/mm/yyyy",
                      ),
                      const SizedBox(height: 20),
                      ReportsDropDown(
                        label: StringKeys.statusLabel,
                        value: alertStatus,
                        items: alertStatuses,
                        hintText: "Select status",
                      ),
                      const SizedBox(height: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(StringKeys.selectTime,
                              style: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: ReportsDateField(
                                  label: "",
                                  value: alertStartTime,
                                  onTap: () => _selectAlertTime(true),
                                  hintText: "00:00",
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: ReportsDateField(
                                  label: "",
                                  value: alertEndTime,
                                  onTap: () => _selectAlertTime(false),
                                  hintText: "00:00",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                    if (widget.isDashboardFilter) ...[
                      ReportsDropDown(
                        label: "Location",
                        value: selectedLocation,
                        items: locations,
                        hintText: "Select location",
                      ),
                      const SizedBox(height: 20),
                      ReportsDropDown(
                        label: "Status",
                        value: selectedPlantStatus,
                        items: plantStatuses,
                        hintText: "Select status",
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: ReportsDateField(
                              label: "Min Capacity",
                              value: minCapacity,
                              hintText: "Enter min",
                              onTap: () => setState(() {
                                minCapacity =
                                    "50"; // Example, replace with input logic
                              }),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ReportsDateField(
                              label: "Max Capacity",
                              value: maxCapacity,
                              hintText: "Enter max",
                              onTap: () => setState(() {
                                maxCapacity =
                                    "100"; // Example, replace with input logic
                              }),
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (widget.isReportingFilter) ...[
                      ReportsDropDown(
                        label: "Alarm Code",
                        value: selectedAlarmCode,
                        items: alarmCodes,
                        hintText: "Select alarm code",
                      ),
                      const SizedBox(height: 20),
                      ReportsDropDown(
                        label: "Working State",
                        value: selectedWorkingState,
                        items: workingStates,
                        hintText: "Select state",
                      ),
                      const SizedBox(height: 20),
                      ReportsDateField(
                        label: StringKeys.selectDate,
                        value: selectedDate,
                        onTap: _selectReportingDate,
                        hintText: "dd/mm/yyyy",
                      ),
                      const SizedBox(height: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(StringKeys.selectTime,
                              style: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: ReportsDateField(
                                  label: "",
                                  value: selectedStartTime,
                                  onTap: () => _selectReportingTime(true),
                                  hintText: "00:00",
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: ReportsDateField(
                                  label: "",
                                  value: selectedEndTime,
                                  onTap: () => _selectReportingTime(false),
                                  hintText: "00:00",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),

          // Footer
          ReportsActionButtons(
            onCancel: widget.onClose,
            onApply: _applyFilters,
          ),
        ],
      ),
    );
  }
}
