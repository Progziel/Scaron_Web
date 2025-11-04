import 'package:bloc/bloc.dart';
import '../../../../core/utils/app_logger_util.dart';

import '../../../../data/models/device_model/device_graph_model.dart';
import '../../../../data/repositories/third_party_repository/device_repository/device_third_repo.dart';
import '../../../../initializer.dart';
import 'device_graph_state.dart';

class DeviceGraphCubit extends Cubit<DeviceGraphState> {
  final  deviceThirdRepository = sl<DeviceThirdRepository>();
  final String goodsId;

  final String email;

  DeviceGraphCubit({required this.goodsId, required this.email})
      : super(const DeviceGraphState(
          status: DeviceGraphStatus.initial,
          selectedTimePeriod: 'day',
          selectedDate: '2025-10-16',
        )) {
    init();
  }

  void init() {
    final now = DateTime.now();
    final currentDate = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    AppLogger.info('DeviceGraphCubit initialized, fetching initial data with date: $currentDate');
    fetchDeviceGraph(
      timePeriod: 'day',
      date: currentDate,
    );
  }

  Future<void> fetchDeviceGraph({
    required String timePeriod,
    required String date,
  }) async {
    AppLogger.info('Fetching device graph: email=$email, goodsId=$goodsId, timePeriod=$timePeriod, date=$date');
    emit(state.copyWith(status: DeviceGraphStatus.loading));

    String apiType;
    switch (timePeriod.toLowerCase()) {
      case 'day':
        apiType = 'day';
        break;
      case 'month':
        apiType = 'month';
        break;
      case 'year':
        apiType = 'year';
        break;
      case 'total':
        apiType = 'total';
        break;
      default:
        apiType = 'day';
    }
    AppLogger.info('Mapped timePeriod=$timePeriod to apiType=$apiType');

    final result = await deviceThirdRepository.getDeviceGraph(
      memberId: email,
      goodsId: goodsId,
      type: apiType,
      date: date,
     
    );

    result.fold(
      (error) {
        AppLogger.error('Error fetching device graph: $error');
        emit(state.copyWith(status: DeviceGraphStatus.error, errorMessage: error));
      },
      (data) {
        final totals = _calculateTotals(data);
        AppLogger.info('Device graph loaded: data=$data, totals=$totals');
        emit(state.copyWith(
          status: DeviceGraphStatus.loaded,
          data: data,
          totals: totals,
          selectedTimePeriod: timePeriod,
          selectedDate: date,
        ));
      },
    );
  }

  Map<String, double> _calculateTotals(List<DeviceGraphModel> data) {
    final totals = <String, double>{
      'Production': 0.0,
      'powerGrid': 0.0,
      'powerBattery': 0.0,
      'Consumption': 0.0,
      'ConsumedDirectly': 0.0,
    };

    for (var item in data) {
      totals['Production'] = (totals['Production'] ?? 0) + (item.production?.toDouble() ?? 0.0);
      totals['powerGrid'] = (totals['powerGrid'] ?? 0) + (item.powerGrid?.toDouble() ?? 0.0);
      totals['powerBattery'] = (totals['powerBattery'] ?? 0) + (item.powerBattery?.toDouble() ?? 0.0);
      totals['Consumption'] = (totals['Consumption'] ?? 0) + (item.consumption?.toDouble() ?? 0.0);
      totals['ConsumedDirectly'] = (totals['ConsumedDirectly'] ?? 0) + (item.consumedDirectly?.toDouble() ?? 0.0);
    }

    return totals;
  }

  void updateTimePeriod(String timePeriod, String date) {
    AppLogger.info('Updating time period: timePeriod=$timePeriod, date=$date');
    fetchDeviceGraph(
      timePeriod: timePeriod,
      date: date,
    );
  }
}