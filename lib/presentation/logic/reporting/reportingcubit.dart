import 'package:elios_app/data/repositories/reporting_repository/reporting_repository.dart';
import 'package:elios_app/initializer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'reportingstate.dart';

class ReportingCubit extends Cubit<ReportingState> {
  final ReportingRepository reportingRepository = sl<ReportingRepository>();

  ReportingCubit() : super(ReportingState.empty()) {
    _loadInitialReports();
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
          print('Error fetching SN list: $error');
          emit(state.copyWith(error: error));
        },
        (snList) {
          print('✅ Fetched ${snList.length} device serial numbers');
          
          // Auto-select first SN if available
          final firstSN = snList.isNotEmpty ? snList.first : null;
          
          emit(state.copyWith(
            deviceSNList: snList,
            selectedSN: firstSN,
          ));
          
          // Auto-fetch report for first device
          if (firstSN != null) {
            fetchDeviceReport();
          }
        },
      );
    } catch (e) {
      print('Exception in fetchDeviceSNList: $e');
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
      print('Error parsing date: $e');
      return date; // Return original if parsing fails
    }
  }

  /// Fetch device report based on current selections
  Future<void> fetchDeviceReport() async {
    if (state.selectedSN == null) {
      print('⚠️ No device selected');
      return;
    }

    emit(state.copyWith(isLoadingDeviceReports: true));

    try {
      // Format date based on report type
      final formattedDate = _formatDateForType(state.selectedDate, state.selectedType);
      
      print('📅 Formatted date for type "${state.selectedType}": $formattedDate');
      
      final result = await reportingRepository.getDeviceReport(
        sn: state.selectedSN!,
        date: formattedDate,
        type: state.selectedType,
      );
      
      result.fold(
        (error) {
          print('❌ Error fetching device report: $error');
          emit(state.copyWith(
            error: error,
            isLoadingDeviceReports: false,
          ));
        },
        (reports) {
          print('═══════════════════════════════════════');
          print('✅ Successfully fetched device reports');
          print('═══════════════════════════════════════');
          print('📊 Report Type: ${state.selectedType}');
          print('📊 Device SN: ${state.selectedSN}');
          print('📊 Formatted Date: ${_formatDateForType(state.selectedDate, state.selectedType)}');
          print('📊 Total Entries: ${reports.length}');
          print('═══════════════════════════════════════');
          
          // Print detailed report data
          if (reports.isNotEmpty) {
            print('📋 Report Entries Details:');
            for (var i = 0; i < reports.length; i++) {
              print('   Entry ${i + 1}: ${reports[i]}');
            }
          } else {
            print('⚠️ No report entries found for the selected criteria');
          }
          print('═══════════════════════════════════════');
          
          emit(state.copyWith(
            deviceReports: reports,
            isLoadingDeviceReports: false,
            error: null,
          ));
        },
      );
    } catch (e) {
      print('❌ Exception in fetchDeviceReport: $e');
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
    emit(state.copyWith(selectedType: type));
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
}
