import 'package:bloc/bloc.dart';
import '../../../../core/utils/app_logger_util.dart';

import '../../../../data/repositories/third_party_repository/device_repository/battery_graph_repo.dart';
import 'battery-graph_state.dart';

class DeviceBatteryGraphCubit extends Cubit<DeviceBatteryGraphState> {
  final batteryThirdPartyRepository = BatteryThirdPartyRepository();
  final String sn;

  DeviceBatteryGraphCubit({
    required this.sn,
  }) : super(DeviceBatteryGraphState.initial()) {
    init();
  }

  void init() {
    final now = DateTime.now();
    final currentDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    AppLogger.info(
        'DeviceBatteryGraphCubit initialized, fetching initial data with date: $currentDate');
    fetchBatteryGraph(date: currentDate);
  }

  Future<void> fetchBatteryGraph({
    required String date,
  }) async {
    AppLogger.info('Fetching battery graph: sn=$sn, date=$date');
    emit(state.copyWith(status: DeviceBatteryGraphStatus.loading));

    final result = await batteryThirdPartyRepository.getBatterGraph(
      sn: sn,
      date: date,
      pageNo: 1,
      pageSize: 50,
    );

    result.fold(
      (error) {
        AppLogger.error('Error fetching battery graph: $error');
        emit(state.copyWith(
            status: DeviceBatteryGraphStatus.error, errorMessage: error));
      },
      (data) {
        AppLogger.info('Battery graph loaded: data length=${data.length}');
        emit(state.copyWith(
          status: DeviceBatteryGraphStatus.loaded,
          data: data,
          selectedDate: date,
        ));
      },
    );
  }

  void updateDate(String date) {
    AppLogger.info('Updating date: date=$date');
    fetchBatteryGraph(date: date);
  }
}
