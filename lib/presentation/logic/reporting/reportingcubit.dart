import 'package:flutter_bloc/flutter_bloc.dart';
import 'reportingstate.dart';

class ReportingCubit extends Cubit<ReportingState> {
  ReportingCubit() : super(ReportingState.empty()) {
    _loadInitialReports();
  }

  void _loadInitialReports() {
    emit(state.copyWith(isLoading: true));
    loadDailyReports();
    loadMonthlyReports();
    loadAnnualReports();

    emit(state.copyWith(isLoading: false));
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
