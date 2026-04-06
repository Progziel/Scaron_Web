import '../../../../../data/models/device_model/device_battery_detail_model.dart';

enum BatteryDetailStatus { initial, loading, success, error }

class BatteryDetailState {
  final BatteryDetailStatus status;
  final DeviceBatteryDetailModel? data;
  final String errorMessage;

  BatteryDetailState({
    this.status = BatteryDetailStatus.initial,
    this.data,
    this.errorMessage = '',
  });

  BatteryDetailState copyWith({
    BatteryDetailStatus? status,
    DeviceBatteryDetailModel? data,
    String? errorMessage,
  }) {
    return BatteryDetailState(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
