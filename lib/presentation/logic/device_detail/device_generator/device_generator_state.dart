
import '../../listing/device_management/device_generator_model.dart';

class DeviceGeneratorState {
  final bool isLoading;
  final String? errorMessage;
  final DeviceGeneratorModel? generatorDetail;


  const DeviceGeneratorState({
    this.isLoading = false,
    this.errorMessage,
    this.generatorDetail,
 
  });

  DeviceGeneratorState copyWith({
    bool? isLoading,
    String? errorMessage,
    DeviceGeneratorModel? generatorDetail,
 
  }) {
    return DeviceGeneratorState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      generatorDetail: generatorDetail ?? this.generatorDetail,
  
    );
  }

  factory DeviceGeneratorState.empty() => const DeviceGeneratorState();
}
class GenForceOption {
  final int value;
  final String label;

  GenForceOption(this.value, this.label);
}