

import '../../../../data/models/plant_model/plant_management_model.dart';
import '../../../../data/models/plant_model/plant_user_list_model.dart';

class AddPlantState {
  final PlantManagementModel plantModel;
  final List<PlantListModel> userList;
  final List<PlantListModel> installerList;
  final String selectedUser;
  final String installerName;
  final bool notifyPlantOwner;
  final bool isLoading;
  final String? errorMessage;
  final bool isFormValid;

  const AddPlantState({
    required this.plantModel,
    this.userList = const [],
    this.installerList = const [],
    this.selectedUser = '',
    this.installerName = '',
    this.notifyPlantOwner = false,
    this.isLoading = false,
    this.errorMessage,
    this.isFormValid = false,
  });

  factory AddPlantState.initial() {
    return AddPlantState(plantModel: PlantManagementModel());
  }

  AddPlantState copyWith({
    PlantManagementModel? plantModel,
    List<PlantListModel>? userList,
    List<PlantListModel>? installerList,
    String? selectedUser,
    String? installerName,
    bool? notifyPlantOwner,
    bool? isLoading,
    String? errorMessage,
    bool? isFormValid,
  }) {
    return AddPlantState(
      plantModel: plantModel ?? this.plantModel,
      userList: userList ?? this.userList,
      installerList: installerList ?? this.installerList,
      selectedUser: selectedUser ?? this.selectedUser,
      installerName: installerName ?? this.installerName,
      notifyPlantOwner: notifyPlantOwner ?? this.notifyPlantOwner,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }
}