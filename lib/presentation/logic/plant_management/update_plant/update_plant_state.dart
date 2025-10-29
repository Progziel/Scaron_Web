import '../../../../data/models/plant_model/plant_management_model.dart';
import '../../../../data/models/plant_model/plant_user_list_model.dart';

class UpdatePlantState {
  final PlantManagementModel plantModel;
  final List<PlantListModel> installerList;
  final bool isLoading;
  final bool isDataLoading;
  final String? errorMessage;
  final bool isFormValid;

  const UpdatePlantState({
    required this.plantModel,
    this.installerList = const [],
    this.isLoading = false,
    this.isDataLoading = false,
    this.errorMessage,
    this.isFormValid = false,
  });

  factory UpdatePlantState.initial() => UpdatePlantState(plantModel: PlantManagementModel());

  UpdatePlantState copyWith({
    PlantManagementModel? plantModel,
    List<PlantListModel>? installerList,
    bool? isLoading,
    bool? isDataLoading,
    String? errorMessage,
    bool? isFormValid,
  }) {
    return UpdatePlantState(
      plantModel: plantModel ?? this.plantModel,
      installerList: installerList ?? this.installerList,
      isLoading: isLoading ?? this.isLoading,
      isDataLoading: isDataLoading ?? this.isDataLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }
}