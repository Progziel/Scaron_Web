import 'dart:async';
import 'package:bloc/bloc.dart';
import '../../../../core/utils/app_logger_util.dart';

import '../../../../data/models/device_model/device_graph_model.dart';
import '../../../../data/repositories/third_party_repository/device_repository/device_third_repo.dart';
import '../../../../initializer.dart';
import 'device_graph_state.dart';

class DeviceGraphCubit extends Cubit<DeviceGraphState> {
  final deviceThirdRepository = sl<DeviceThirdRepository>();
  final String goodsId;
  final String email;

  DeviceGraphCubit({required this.goodsId, required this.email})
      : super(const DeviceGraphState(
          status: DeviceGraphStatus.initial,
          selectedTimePeriod: 'day',
          selectedDate: '2025-10-16',
          visibleSeries: {
            'Production',
            'powerGrid',
            'Consumption',
            'ConsumedDirectly',
            'epsload',
            'powerBattery',
            'SOC',
            'powerToGrid',
            'powerFromGrid'
          }, // All visible by default
        )) {
    init();
  }

  void init() {
    final now = DateTime.now();
    final currentDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    AppLogger.info(
        'DeviceGraphCubit initialized, fetching initial data with date: $currentDate');
    fetchDeviceGraph(
      timePeriod: 'day',
      date: currentDate,
    );
  }

  Future<void> fetchDeviceGraph({
    required String timePeriod,
    required String date,
  }) async {
    if (goodsId.isEmpty || email.isEmpty) {
      AppLogger.error(
          'goodsId or email is empty, skipping device graph API call');
      emit(state.copyWith(
        status: DeviceGraphStatus.error,
        errorMessage: 'Device ID and email are required',
      ));
      return;
    }

    AppLogger.info(
        'Fetching device graph: email=$email, goodsId=$goodsId, timePeriod=$timePeriod, date=$date');
    emit(state.copyWith(
      status: DeviceGraphStatus.loading,
      selectedDate: date,
      selectedTimePeriod: timePeriod,
    ));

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
        emit(state.copyWith(
            status: DeviceGraphStatus.error, errorMessage: error));
      },
      (data) {
        final totals = _calculateTotals(data, timePeriod);
        AppLogger.info('Device graph loaded: data=$data, totals=$totals');
        emit(state.copyWith(
          status: DeviceGraphStatus.loaded,
          data: data,
          totals: totals,
          selectedTimePeriod: timePeriod,
          selectedDate: date,
          visibleSeries: state.visibleSeries, // Preserve visible series
        ));
      },
    );
  }

  Map<String, double> _calculateTotals(List<DeviceGraphModel> data,
      [String? timePeriod]) {
    final totals = <String, double>{
      'Production': 0.0,
      'powerGrid': 0.0,
      'powerBattery': 0.0,
      'Consumption': 0.0,
      'ConsumedDirectly': 0.0,
    };

    for (var item in data) {
      totals['Production'] =
          (totals['Production'] ?? 0) + (item.production?.toDouble() ?? 0.0);

      // Grid: Use powerGrid for day data, otherwise calculate from powerToGrid - powerFromGrid
      if (timePeriod == 'day' && item.powerGrid != null) {
        totals['powerGrid'] =
            (totals['powerGrid'] ?? 0) + (item.powerGrid!.toDouble().abs());
      } else if (item.powerToGrid != null || item.powerFromGrid != null) {
        final toGrid = (item.powerToGrid?.toDouble() ?? 0.0);
        final fromGrid = (item.powerFromGrid?.toDouble() ?? 0.0);
        totals['powerGrid'] =
            (totals['powerGrid'] ?? 0) + (toGrid - fromGrid).abs();
      }

      // Battery: Use powerBattery if available, otherwise calculate from powerToBattery - powerFromBattery
      if (item.powerBattery != null) {
        totals['powerBattery'] = (totals['powerBattery'] ?? 0) +
            (item.powerBattery!.toDouble().abs());
      } else if (item.powerToBattery != null || item.powerFromBattery != null) {
        final toBattery = (item.powerToBattery?.toDouble() ?? 0.0);
        final fromBattery = (item.powerFromBattery?.toDouble() ?? 0.0);
        totals['powerBattery'] =
            (totals['powerBattery'] ?? 0) + (toBattery - fromBattery).abs();
      }

      totals['Consumption'] =
          (totals['Consumption'] ?? 0) + (item.consumption?.toDouble() ?? 0.0);
      totals['ConsumedDirectly'] = (totals['ConsumedDirectly'] ?? 0) +
          (item.consumedDirectly?.toDouble() ?? 0.0);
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

  void toggleSeriesVisibility(String seriesKey) {
    final currentVisible = Set<String>.from(state.visibleSeries);
    if (currentVisible.contains(seriesKey)) {
      // If clicking on the only visible series, don't hide it
      if (currentVisible.length == 1) {
        return;
      }
      currentVisible.remove(seriesKey);
    } else {
      currentVisible.add(seriesKey);
    }
    emit(state.copyWith(visibleSeries: currentVisible));
  }

  void showOnlySeries(String seriesKey) {
    emit(state.copyWith(visibleSeries: {seriesKey}));
  }

  @override
  Future<void> close() {
    return super.close();
  }
}
