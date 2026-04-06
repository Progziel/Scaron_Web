import 'dart:async';
import 'package:bloc/bloc.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../data/repositories/third_party_repository/device_repository/battery_graph_repo.dart';
import 'battery_monthly_graph_state.dart';
import 'package:intl/intl.dart';

class DeviceBatteryMonthlyGraphCubit
    extends Cubit<DeviceBatteryMonthlyGraphState> {
  final batteryThirdPartyRepository = BatteryThirdPartyRepository();
  final String sn;

  DeviceBatteryMonthlyGraphCubit({
    required this.sn,
  }) : super(DeviceBatteryMonthlyGraphState.initial()) {
    init();
  }

  void init() {
    final now = DateTime.now();
    final currentDate = DateFormat('yyyy-MM').format(now);
    AppLogger.info(
        'DeviceBatteryMonthlyGraphCubit initialized, fetching initial data with date: $currentDate');
    fetchBatteryGraph(date: currentDate, period: 'monthly');
  }

  Future<void> fetchBatteryGraph({
    required String date,
    required String period,
  }) async {
    if (sn.isEmpty) {
      AppLogger.error(
          'sn is empty, skipping battery historical graph API call');
      emit(state.copyWith(
        status: DeviceBatteryMonthlyGraphStatus.error,
        errorMessage: 'Device serial number is required',
      ));
      return;
    }

    AppLogger.info(
        'Fetching battery historical graph: sn=$sn, period=$period, date=$date');
    emit(state.copyWith(
      status: DeviceBatteryMonthlyGraphStatus.loading,
      selectedDate: date,
      period: period,
    ));

    final result = await batteryThirdPartyRepository.getBatteryHistoricalGraph(
      sn: sn,
      period: period,
      date: date,
    );

    result.fold(
      (error) {
        AppLogger.error('Error fetching battery historical graph: $error');
        emit(state.copyWith(
            status: DeviceBatteryMonthlyGraphStatus.error,
            errorMessage: error));
      },
      (data) {
        AppLogger.info(
            'Battery historical graph loaded: data length=${data.length}');
        emit(state.copyWith(
          status: DeviceBatteryMonthlyGraphStatus.loaded,
          data: data,
          selectedDate: date,
          period: period,
        ));
      },
    );
  }

  void updateDateAndPeriod(String date, String period) {
    AppLogger.info('Updating historical graph: date=$date, period=$period');
    fetchBatteryGraph(date: date, period: period);
  }

  @override
  Future<void> close() {
    return super.close();
  }
}
