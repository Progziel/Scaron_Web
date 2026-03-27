import 'package:equatable/equatable.dart';
import '../../../../data/models/device_model/device_battery_graph_model.dart';


enum DeviceBatteryGraphStatus { initial, loading, loaded, error }

class DeviceBatteryGraphState extends Equatable {
  final DeviceBatteryGraphStatus status;
  final List<DeviceBatteryGraphModel> data;
  final String selectedTimePeriod;
  final String selectedDate;
  final String? errorMessage;

  const DeviceBatteryGraphState({
    required this.status,
    this.data = const [],
    required this.selectedTimePeriod,
    required this.selectedDate,
    this.errorMessage,
  });

  factory DeviceBatteryGraphState.initial() {
    final now = DateTime.now();
    final currentDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    return DeviceBatteryGraphState(
      status: DeviceBatteryGraphStatus.initial,
      selectedTimePeriod: 'day',
      selectedDate: currentDate,
    );
  }

  DeviceBatteryGraphState copyWith({
    DeviceBatteryGraphStatus? status,
    List<DeviceBatteryGraphModel>? data,
    String? selectedTimePeriod,
    String? selectedDate,
    String? errorMessage,
  }) {
    return DeviceBatteryGraphState(
      status: status ?? this.status,
      data: data ?? this.data,
      selectedTimePeriod: selectedTimePeriod ?? this.selectedTimePeriod,
      selectedDate: selectedDate ?? this.selectedDate,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props =>
      [status, data, selectedTimePeriod, selectedDate, errorMessage];
}
