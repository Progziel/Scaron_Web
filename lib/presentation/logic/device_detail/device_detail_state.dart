import 'package:elios_app/data/models/device_model/device_flow_model.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_detail_model.dart';

class DeviceDetailState {
  
  
  final bool isLoading;
  final String? errorMessage;
  final DeviceDetailModel? deviceDetail;
  final DeviceFlowModel? deviceFlow;

  const DeviceDetailState({
    this.isLoading = false,
    this.errorMessage,
    this.deviceDetail,
    this.deviceFlow,
  });

  DeviceDetailState copyWith({
    bool? isLoading,
    String? errorMessage,
    DeviceDetailModel? deviceDetail,
    DeviceFlowModel? deviceFlow,
  }) {
    return DeviceDetailState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      deviceDetail: deviceDetail ?? this.deviceDetail,
      deviceFlow: deviceFlow ?? this.deviceFlow,
    );
  }

  factory DeviceDetailState.empty() => const DeviceDetailState();
}
