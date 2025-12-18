
class PlantManagementState {
  final bool isLoading;
  final List<Map<String, dynamic>>? plants;

  PlantManagementState({
    this.isLoading = false,
    this.plants,
  });

  factory PlantManagementState.empty() => PlantManagementState();

  PlantManagementState copyWith({
    bool? isLoading,  
    List<Map<String, dynamic>>? plants,
  }) {
    return PlantManagementState(
      isLoading: isLoading ?? this.isLoading,
      plants: plants ?? this.plants,
    );
  }
}
