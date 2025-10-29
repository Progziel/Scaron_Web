import '../../../../data/models/plant_model/plant_management_model.dart';

class PlantDetailState {
  final bool isLoading;
  final bool isUpdateLoading;
  final String? errorMessage;
  final PlantManagementModel? plantInfo;
  final bool isExpanded;

  PlantDetailState({
    this.isLoading = false,
    this.isUpdateLoading = false,
    this.errorMessage,
    this.plantInfo,
    this.isExpanded = false,
  });

  factory PlantDetailState.initial() {
    return PlantDetailState();
  }

  PlantDetailState copyWith({
    bool? isLoading,
    bool? isUpdateLoading,
    String? errorMessage,
    PlantManagementModel? plantInfo,
    bool? isExpanded,
  }) {
    return PlantDetailState(
      isLoading: isLoading ?? this.isLoading,
      isUpdateLoading: isUpdateLoading ?? this.isUpdateLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      plantInfo: plantInfo ?? this.plantInfo,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}