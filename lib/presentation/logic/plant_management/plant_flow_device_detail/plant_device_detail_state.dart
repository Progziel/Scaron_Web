

import '../../../../data/models/plant_model/device_flow_detail.dart';

class DeviceFlowDetailState {
  final bool isLoading;
  final String? errorMessage;
  final DeviceFlowDetailModel? details;

  DeviceFlowDetailState({
    this.isLoading = false,
    this.errorMessage,
    this.details,
  });

  factory DeviceFlowDetailState.initial() =>  DeviceFlowDetailState();

  DeviceFlowDetailState copyWith({
    bool? isLoading,
    String? errorMessage,
    DeviceFlowDetailModel? details,
  }) {
    return DeviceFlowDetailState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      details: details ?? this.details,
    );
  }
}