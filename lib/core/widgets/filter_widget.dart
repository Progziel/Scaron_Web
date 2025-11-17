import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/app_data/user_roles.dart';
import '../../data/enums/filter_enums.dart';
import '../../data/models/user_model/user_model.dart';
import '../../initializer.dart';
import '../styles/app_styles.dart';
import '../styles/theme/app_color.dart';
import '../translation/string_keys.dart';
import '../utils/app_logger_util.dart';
import '../utils/spaces_util.dart';
import 'date_field_widget.dart';
import 'elios_button.dart';
import 'elios_dropdown.dart';
import 'text_field_widget.dart';
import '../../core/widgets/google_map_places/places_cubit.dart';
import '../../core/widgets/google_map_places/places_text_field.dart';

List<String> getRolesForUser() {
  final userRole = localStorage.getUser()?.role;
  AppLogger.info('Current user role for filter: $userRole');
  return userRole == UserRole.admin
      ? adminRoles
      : userRole == UserRole.subAdmin
          ? subAdminRoles
          : userRole == UserRole.distributor
              ? distributerRoles
              : userRole == UserRole.installer
                  ? installerRoles
                  : customerRoles;
}

/// ---------------------------------------------------------------------------
///  UPDATED: Filter Dialog with Google Places for Location
/// ---------------------------------------------------------------------------
void showFilterDialog({
  required BuildContext context,
  required FilterType filterType,
  required Function(Map<String, dynamic>) onApply,
  required Function() onReset,
}) {
  // ───── Controllers / state ─────
  final plantLocationController = TextEditingController();
  final userLocationController = TextEditingController();

  // Hidden lat/long (not shown in UI, but sent to API)
  double? plantLat, plantLng;
  double? userLat, userLng;

  bool? isActive = true;
  String? selectedRole;
  DateTime? startDate;
  DateTime? endDate;
  RangeValues capacityRange = const RangeValues(0, 40000);

  // ───── Helper: clear all fields ─────
  void clearFields() {
    plantLocationController.clear();
    userLocationController.clear();
    plantLat = plantLng = null;
    userLat = userLng = null;
    isActive = true;
    selectedRole = null;
    startDate = null;
    endDate = null;
    capacityRange = const RangeValues(0, 40000);
  }

  // ───── Helper: date validation ─────
  bool validateDates() {
    if (startDate != null && endDate != null && endDate!.isBefore(startDate!)) {
      return false;
    }
    return true;
  }

  // ───── Helper: build filter map with REAL lat/long ─────
  Map<String, dynamic> getFilters() {
    switch (filterType) {
      case FilterType.plant:
        return {
          'startCapacity': capacityRange.start,
          'endCapacity': capacityRange.end,
          'location': plantLocationController.text.isEmpty ? null : plantLocationController.text,
          'latitude': plantLat,
          'longitude': plantLng,
        };
      case FilterType.user:
        return {
          'role': selectedRole,
          'IsActive': isActive,
          'location': userLocationController.text.isEmpty ? null : userLocationController.text,
          'latitude': userLat,
          'longitude': userLng,
        };
      case FilterType.logs:
        return {
          'role': selectedRole,
          'startDate': startDate != null
              ? DateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'").format(startDate!.toUtc())
              : null,
          'endDate': endDate != null
              ? DateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'").format(endDate!.toUtc())
              : null,
        };
      default:
        return {};
    }
  }

  // ───── Show the dialog ─────
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        contentPadding: EdgeInsets.zero,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16),
        content: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ───── Header ─────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        StringKeys.filter,
                        style: AppStyles.subHeading2(color: AppColors.textBlack),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.close, color: AppColors.black),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ───── Plant filter ─────
                  if (filterType == FilterType.plant) ...[
                    Text(StringKeys.plantCapacityRange, style: AppStyles.body2()),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        valueIndicatorColor: AppColors.primary.withValues(alpha: 0.5),
                        valueIndicatorTextStyle: const TextStyle(color: AppColors.themeTextDark),
                      ),
                      child: RangeSlider(
                        values: capacityRange,
                        min: 0,
                        max: 40000,
                        divisions: 100,
                        labels: RangeLabels(
                          capacityRange.start.toStringAsFixed(1),
                          capacityRange.end.toStringAsFixed(1),
                        ),
                        activeColor: AppColors.primary,
                        inactiveColor: AppColors.lightGrey,
                        onChanged: (v) => setState(() => capacityRange = v),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Min: ${capacityRange.start.toStringAsFixed(1)} KW', style: AppStyles.body2()),
                          Text('Max: ${capacityRange.end.toStringAsFixed(1)} KW', style: AppStyles.body2()),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ───── Google Places for Plant Location ─────
                    Text(StringKeys.location, style: AppStyles.body()),
                    BlocProvider<GooglePlacesCubit>(
                      create: (_) => GooglePlacesCubit(),
                      child: Builder(builder: (context) {
                        return GooglePlacesSearchFieldWeb(
                          labelText: StringKeys.location,
                          hintText: StringKeys.enterPlantLocation,
                          controller: plantLocationController,
                          onPlaceSelected: (address, lat, lng, timezone, region) {
                            setState(() {
                              plantLocationController.text = address;
                              plantLat = lat;
                              plantLng = lng;
                            });
                          },
                        );
                      }),
                    ),
                  ]

                  // ───── User filter ─────
                  else if (filterType == FilterType.user) ...[
                    Row(
                      children: [
                        EliosButton(
                          title: 'Active',
                          width: 100,
                          height: 40,
                          backgroundColor: isActive == true ? AppColors.primary : AppColors.lightGrey,
                          textColor: isActive == true ? AppColors.white : AppColors.themeTextDark,
                          onTap: () => setState(() => isActive = true),
                        ),
                        const SizedBox(width: 10),
                        EliosButton(
                          title: 'Inactive',
                          width: 100,
                          height: 40,
                          backgroundColor: isActive == false ? AppColors.primary : AppColors.lightGrey,
                          textColor: isActive == false ? AppColors.white : AppColors.themeTextDark,
                          textSize: 14,
                          onTap: () => setState(() => isActive = false),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // ───── Google Places for User Location ─────
                    Text(StringKeys.location, style: AppStyles.body()),
                    BlocProvider<GooglePlacesCubit>(
                      create: (_) => GooglePlacesCubit(),
                      child: Builder(builder: (context) {
                        return GooglePlacesSearchFieldWeb(
                          labelText: StringKeys.location,
                          hintText: StringKeys.enterUserLocation,
                          controller: userLocationController,
                          onPlaceSelected: (address, lat, lng, timezone, region) {
                            setState(() {
                              userLocationController.text = address;
                              userLat = lat;
                              userLng = lng;
                            });
                          },
                        );
                      }),
                    ),
                  ]

                  // ───── Logs filter ─────
                  else if (filterType == FilterType.logs) ...[
                    EliosDropdown<String>(
                      items: getRolesForUser(),
                      labelText: StringKeys.role,
                      hintText: StringKeys.selectRole,
                      getLabel: (role) => role,
                      onItemSelected: (role) => setState(() => selectedRole = role),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: EliosDateField(
                            labelText: StringKeys.startDate,
                            hintText: StringKeys.selectStartDate,
                            onChanged: (date) => setState(() => startDate = date),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: EliosDateField(
                            labelText: StringKeys.endDate,
                            hintText: StringKeys.selectEndDate,
                            onChanged: (date) => setState(() => endDate = date),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                          ),
                        ),
                      ],
                    ),
                  ],

                  // ───── Date error (logs only) ─────
                  if (filterType == FilterType.logs && !validateDates())
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        StringKeys.endDateError,
                        style: AppStyles.body3(color: AppColors.errors),
                      ),
                    ),

                  const SizedBox(height: 24),

                  // ───── Action buttons ─────
                  Row(
                    children: [
                      Expanded(
                        child: EliosButton(
                          title: StringKeys.reset,
                          trailing: const Icon(Icons.refresh_outlined, color: AppColors.faults),
                          backgroundColor: AppColors.faults.withValues(alpha: 0.1),
                          textColor: AppColors.faults,
                          onTap: () {
                            clearFields();
                            setState(() {});
                            onReset();
                          },
                        ),
                      ),
                      SpaceW10(),
                      Expanded(
                        child: EliosButton(
                          title: StringKeys.applyFilter,
                          textSize: 14,
                          backgroundColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          onTap: () {
                            if (filterType == FilterType.logs && !validateDates()) {
                              return;
                            }
                            final filters = getFilters();
                            onApply(filters);
                            Navigator.of(ctx).pop();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}