import 'package:equatable/equatable.dart';
import '../../../../../data/models/device_model/device_battery_graph_model.dart';
import 'package:intl/intl.dart';

enum DeviceBatteryMonthlyGraphStatus { initial, loading, loaded, error }

class DeviceBatteryMonthlyGraphState extends Equatable {
  final DeviceBatteryMonthlyGraphStatus status;
  final List<DeviceBatteryGraphModel> data;
  final String errorMessage;
  final String selectedDate;
  final String period; // 'monthly' or 'yearly'

  const DeviceBatteryMonthlyGraphState({
    required this.status,
    required this.data,
    required this.errorMessage,
    required this.selectedDate,
    required this.period,
  });

  factory DeviceBatteryMonthlyGraphState.initial() {
    return DeviceBatteryMonthlyGraphState(
      status: DeviceBatteryMonthlyGraphStatus.initial,
      data: const [],
      errorMessage: '',
      selectedDate: DateFormat('yyyy-MM').format(DateTime.now()),
      period: 'monthly',
    );
  }

  DeviceBatteryMonthlyGraphState copyWith({
    DeviceBatteryMonthlyGraphStatus? status,
    List<DeviceBatteryGraphModel>? data,
    String? errorMessage,
    String? selectedDate,
    String? period,
  }) {
    return DeviceBatteryMonthlyGraphState(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: errorMessage ?? this.errorMessage,
      selectedDate: selectedDate ?? this.selectedDate,
      period: period ?? this.period,
    );
  }

  @override
  List<Object?> get props => [status, data, errorMessage, selectedDate, period];
}
