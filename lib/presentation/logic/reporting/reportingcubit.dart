
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/data/repositories/reporting_repository/reporting_repository.dart';
import 'package:elios_app/initializer.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_logger_util.dart';
import 'reportingstate.dart';

class ReportingCubit extends Cubit<ReportingState> {
  final  reportingRepository = sl<ReportingRepository>();
  final ScrollController scrollController = ScrollController();
  int _currentPage = 1;
  bool _hasReachedMax = false;

  ReportingCubit() : super(ReportingState.empty()) {
    _loadInitialReports();
    _setupScrollListener();
  }

  // ✅ SETUP SCROLL LISTENER FOR INFINITE SCROLL
  void _setupScrollListener() {
    scrollController.addListener(() {
      if (scrollController.hasClients) {
        // Load more when user scrolls near bottom (200px from end)
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200) {
          if (!_hasReachedMax && 
              !state.isPaginationLoading && 
              !state.isLoadingDeviceReports &&
              !isClosed) {
            _loadMoreReports();
          }
        }
      }
    });
  }

  // ✅ LOAD MORE REPORTS (NEXT PAGE)
  Future<void> _loadMoreReports() async {
    if (state.selectedSN == null || _hasReachedMax) return;

    emit(state.copyWith(isPaginationLoading: true));

    try {
      final formattedDate = _formatDateForType(state.selectedDate, state.selectedType);
      final nextPage = _currentPage + 1;

      final result = await reportingRepository.getDeviceReport(
        sn: state.selectedSN!,
        date: formattedDate,
        type: state.selectedType,
        page: nextPage,
        pageSize: state.pageSize,
      );

      result.fold(
        (error) {
          AppLogger.error('❌ Error loading more reports: $error');
          emit(state.copyWith(
            error: error,
            isPaginationLoading: false,
          ));
        },
        (newReports) {
          if (newReports.isEmpty) {
            // No more data available
            _hasReachedMax = true;
            emit(state.copyWith(
              hasReachedMax: true,
              isPaginationLoading: false,
            ));
          } else {
            // Append new reports to existing list
            final updatedReports = [...state.deviceReports, ...newReports];
            _currentPage = nextPage;
            
            // If returned less than pageSize, we've reached the end
            if (newReports.length < state.pageSize) {
              _hasReachedMax = true;
            }

            emit(state.copyWith(
              deviceReports: updatedReports,
              currentPage: _currentPage,
              hasReachedMax: _hasReachedMax,
              isPaginationLoading: false,
              error: null,
            ));
          }
        },
      );
    } catch (e) {
        AppLogger.error('❌ Exception loading more reports: $e');
      emit(state.copyWith(
        error: e.toString(),
        isPaginationLoading: false,
      ));
    }
  }

  void _loadInitialReports() {
    emit(state.copyWith(isLoading: true));
    loadDailyReports();
    loadMonthlyReports();
    loadAnnualReports();
    fetchDeviceSNList(); // Load device list on init

    emit(state.copyWith(isLoading: false));
  }

  /// Fetch device serial number list
  Future<void> fetchDeviceSNList() async {
    try {
      final result = await reportingRepository.getDeviceSNList();
      
      result.fold(
        (error) {
            AppLogger.error('Error fetching SN list: $error');
          emit(state.copyWith(error: error));
        },
        (snList) {
            AppLogger.info('✅ Fetched ${snList.length} device serial numbers');
          
          // ✅ DON'T AUTO-SELECT - Let user select manually
          emit(state.copyWith(
            deviceSNList: snList,
            selectedSN: null, // No auto-selection
          ));
          
          // ✅ DON'T AUTO-FETCH - Wait for user to select SN
        },
      );
    } catch (e) {
        AppLogger.error('Exception in fetchDeviceSNList: $e');
      emit(state.copyWith(error: e.toString()));
    }
  }

  /// Format date based on report type
  /// - 'day' -> yyyy-mm-dd
  /// - 'month' -> yyyy-mm
  /// - 'year' -> yyyy
  String _formatDateForType(String date, String type) {
    try {
      // Handle different input formats
      String dateToParse = date;
      
      // If date is already in YYYY-MM format (for monthly), add day 1 for parsing
      if (date.length == 7 && date.contains('-') && !date.contains('-', 7)) {
        dateToParse = '$date-01';
      }
      // If date is already in YYYY format (for yearly), add month and day for parsing
      else if (date.length == 4 && RegExp(r'^\d{4}$').hasMatch(date)) {
        dateToParse = '$date-01-01';
      }
      
      final dateTime = DateTime.parse(dateToParse);
      
      switch (type) {
        case 'month':
          return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}';
        case 'year':
          return '${dateTime.year}';
        case 'day':
        default:
          return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
      }
    } catch (e) {
        AppLogger.error('Error parsing date: $e');
      return date; // Return original if parsing fails
    }
  }

  /// Fetch device report based on current selections (RESETS PAGINATION)
  Future<void> fetchDeviceReport() async {
    if (state.selectedSN == null) {
        AppLogger.info('⚠️ No device selected');
      return;
    }

    // ✅ RESET PAGINATION WHEN FETCHING NEW REPORT
    _currentPage = 1;
    _hasReachedMax = false;

    emit(state.copyWith(
      isLoadingDeviceReports: true,
      currentPage: 1,
      hasReachedMax: false,
    ));

    try {
      // Format date based on report type
      final formattedDate = _formatDateForType(state.selectedDate, state.selectedType);
      
        AppLogger.info('📅 Formatted date for type "${state.selectedType}": $formattedDate');
        AppLogger.info('📄 Loading page 1 with pageSize: ${state.pageSize}');
      
      final result = await reportingRepository.getDeviceReport(
        sn: state.selectedSN!,
        date: formattedDate,
        type: state.selectedType,
        page: 1,
        pageSize: state.pageSize,
      );
      
      result.fold(
        (error) {
           AppLogger.info('❌ Error fetching device report: $error');
          emit(state.copyWith(
            error: error,
            isLoadingDeviceReports: false,
          ));
        },
        (reports) {
            AppLogger.info('═══════════════════════════════════════');
            AppLogger.info('✅ Successfully fetched device reports');
            AppLogger.info('═══════════════════════════════════════');
            AppLogger.info('📊 Report Type: ${state.selectedType}');
            AppLogger.info('📊 Device SN: ${state.selectedSN}');
            AppLogger.info('📊 Formatted Date: ${_formatDateForType(state.selectedDate, state.selectedType)}');
           AppLogger.info('📊 Page Size: ${state.pageSize}');
           AppLogger.info('📊 Entries in this page: ${reports.length}');
           AppLogger.info('═══════════════════════════════════════');
          
          // Check if we've reached max (less than pageSize means no more data)
          if (reports.length < state.pageSize) {
            _hasReachedMax = true;
          }
          
          emit(state.copyWith(
            deviceReports: reports,
            isLoadingDeviceReports: false,
            currentPage: 1,
            hasReachedMax: _hasReachedMax,
            error: null,
          ));
        },
      );
    } catch (e) {
       AppLogger.error('❌ Exception in fetchDeviceReport: $e');
      emit(state.copyWith(
        error: e.toString(),
        isLoadingDeviceReports: false,
      ));
    }
  }

  /// Select a device by serial number
  void selectDevice(String sn) {
    emit(state.copyWith(selectedSN: sn));
    fetchDeviceReport();
  }

  /// Change selected date
  void selectDate(String date) {
    emit(state.copyWith(selectedDate: date));
    fetchDeviceReport();
  }

  /// Change report type (day/month/year)
  void selectType(String type) {
    final normalizedDate = _formatDateForType(state.selectedDate, type);
    emit(state.copyWith(selectedType: type, selectedDate: normalizedDate));
    fetchDeviceReport();
  }
  void loadDailyReports() {
    final data = List.generate(10, (i) {
      return {
        "id": i + 1,
        "time": "10:${i} AM",
        "sn": "1031201243210$i",
        "alarmCode": "A$i",
        "workingState": i % 2 == 0 ? "Normal" : "Alarm",
        "dcPower": "${200 + i * 5}",
        "totalPower": "${0.4 + i * 0.01}",
        "soc": "${50 + i}%",
        "batteryState": i % 2 == 0 ? "Active" : "Idle",
        "totalEnergy": "${1400 + i * 10}",
        "totalCost": "${300 + i * 5}",
      };
    });

    emit(state.copyWith(dailyReports: data));
  }

  void loadMonthlyReports() {
    final data = List.generate(10, (i) {
      return {
        "id": i + 1,
        "date": "0${i + 1} Jun 25",
        "sn": "1031201243210$i",
        "dailyYield": "${10 + i * 2}",
        "loadHours": "${1.5 + i * 0.1}",
        "energyToGrid": "${12 + i * 1.2}",
        "energyFromGrid": "${6 + i * 0.5}",
        "charge": "${i * 0.3}",
        "discharge": "${i * 0.2}",
        "consumed": "${7 + i * 0.5}",
        "pv": "${15 + i * 0.8}",
      };
    });

    emit(state.copyWith(monthlyReports: data));
  }

  /// Load Annual Reports
  void loadAnnualReports() {
    final data = List.generate(12, (i) {
      return {
        "id": i + 1,
        "month": "Month ${i + 1}",
        "sn": "1031201243210$i",
        "monthlyYield": "${100 + i * 20}",
        "fullLoadHours": "${20 + i * 2}",
        "energyToGrid": "${120 + i * 5}",
        "energyFromGrid": "${70 + i * 3}",
        "charge": "${10 + i}",
        "discharge": "${8 + i}",
        "consumed": "${50 + i * 4}",
        "pv": "${200 + i * 15}",
      };
    });

    emit(state.copyWith(annualReports: data));
  }

  /// Refresh all reports at once
  void refreshReports() {
    _loadInitialReports();
  }

  /// Add new Daily Report
  void addDailyReport(Map<String, dynamic> report) {
    final updated = List<Map<String, dynamic>>.from(state.dailyReports)
      ..add({...report, "id": DateTime.now().millisecondsSinceEpoch});
    emit(state.copyWith(dailyReports: updated));
  }

  /// Update Daily Report
  void updateDailyReport(int id, Map<String, dynamic> updatedReport) {
    final updated = state.dailyReports.map((r) {
      if (r["id"] == id) return {...r, ...updatedReport};
      return r;
    }).toList();
    emit(state.copyWith(dailyReports: updated));
  }

  /// Delete Daily Report
  void deleteDailyReport(int id) {
    final updated =
        state.dailyReports.where((r) => r["id"] != id).toList();
    emit(state.copyWith(dailyReports: updated));
  }

  /// Similarly add update/delete for Monthly & Annual if needed

  int get totalDailyReports => state.dailyReports.length;
  int get totalMonthlyReports => state.monthlyReports.length;
  int get totalAnnualReports => state.annualReports.length;

  @override
  Future<void> close() {
    scrollController.dispose();
    return super.close();
  }




//export report
// 2. ADD METHOD TO YOUR CUBIT (ReportingCubit)
Future<void> exportDeviceReport(context) async {
  if (state.selectedSN == null) {
    AppLogger.info('⚠️ No device selected for export');
    showCustomSnackbar(context: context, message: StringKeys.exportError);
    return;
  }

  emit(state.copyWith(isExporting: true));

  try {
    final formattedDate = _formatDateForType(state.selectedDate, state.selectedType);
    
    AppLogger.info('📥 Starting export for SN: ${state.selectedSN}');
    
    await reportingRepository.downloadReportCSV(
      sn: state.selectedSN!,
      date: formattedDate,
      type: state.selectedType,
    );
    
    emit(state.copyWith(
      isExporting: false,
      error: null,
    ));
  } catch (e) {
    AppLogger.error('❌ Exception in exportDeviceReport: $e');
    emit(state.copyWith(
      error: e.toString(),
      isExporting: false,
    ));
  }
}


}