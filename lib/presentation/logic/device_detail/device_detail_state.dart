
import 'package:elios_app/presentation/logic/listing/device_management/device_detail_model.dart';

class DeviceDetailState {
  final bool isLoading;
  final String? errorMessage;
  final DeviceDetailModel? deviceDetail;

  const DeviceDetailState({
    this.isLoading = false,
    this.errorMessage,
    this.deviceDetail,
  });

  DeviceDetailState copyWith({
    bool? isLoading,
    String? errorMessage,
    DeviceDetailModel? deviceDetail,
  }) {
    return DeviceDetailState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      deviceDetail: deviceDetail ?? this.deviceDetail,
    );
  }

  factory DeviceDetailState.empty() => const DeviceDetailState();
}
