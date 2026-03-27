import 'package:equatable/equatable.dart';

import '../../../../data/models/device_model/device_graph_model.dart';

enum DeviceGraphStatus { initial, loading, loaded, error }

class DeviceGraphState extends Equatable {
  final DeviceGraphStatus status;
  final List<DeviceGraphModel>? data;
  final Map<String, double> totals;
  final String selectedTimePeriod;
  final String selectedDate;
  final String? errorMessage;
  final Set<String> visibleSeries; // Track which series are visible

  const DeviceGraphState({
    required this.status,
    this.data,
    this.totals = const {},
    required this.selectedTimePeriod,
    required this.selectedDate,
    this.errorMessage,
    this.visibleSeries = const {
      'Production',
      'powerGrid',
      'Consumption',
      'ConsumedDirectly'
    }, // All visible by default
  });

  factory DeviceGraphState.empty() {
    return const DeviceGraphState(
      status: DeviceGraphStatus.initial,
      selectedTimePeriod: 'day',
      selectedDate: '2025-10-16',
    );
  }

  DeviceGraphState copyWith({
    DeviceGraphStatus? status,
    List<DeviceGraphModel>? data,
    Map<String, double>? totals,
    String? selectedTimePeriod,
    String? selectedDate,
    String? errorMessage,
    Set<String>? visibleSeries,
  }) {
    return DeviceGraphState(
      status: status ?? this.status,
      data: data ?? this.data,
      totals: totals ?? this.totals,
      selectedTimePeriod: selectedTimePeriod ?? this.selectedTimePeriod,
      selectedDate: selectedDate ?? this.selectedDate,
      errorMessage: errorMessage ?? this.errorMessage,
      visibleSeries: visibleSeries ?? this.visibleSeries,
    );
  }

  @override
  List<Object?> get props => [
        status,
        data,
        totals,
        selectedTimePeriod,
        selectedDate,
        errorMessage,
        visibleSeries
      ];
}
