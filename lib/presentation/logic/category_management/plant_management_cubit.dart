import 'package:elios_app/presentation/logic/category_management/plant_management_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/styles/app_images.dart'; // For avatar placeholder

class PlantManagementCubit extends Cubit<PlantManagementState> {
  PlantManagementCubit() : super(PlantManagementState.empty()) {
    // Initial data load (simulated)
    _loadInitialPlants();
  }

  void _loadInitialPlants() {
    emit(state.copyWith(isLoading: true));
    // Simulate API call or initial data
    final initialPlants = [
      {
        'id': 1,
        'status': 'Online',
        'name': 'Maple Solar Farm',
        'owner': 'Daniel Moore',
        'avatar': AppImages.dummyUser,
        'location': 'Ottawa, Ontario',
        'sn': '1012020000001220',
        'deviceTotal': 1,
        'capacity': '25 kW',
        'createdDate': '2024-10-12',
      },
      {
        'id': 2,
        'status': 'Offline',
        'name': 'Ontario Lake Plant',
        'owner': 'Noah Campbell',
        'avatar': AppImages.dummyUser,
        'location': 'Kingston, Ontario',
        'sn': '1012020000001330',
        'deviceTotal': 3,
        'capacity': '12 kW',
        'createdDate': '2024-10-12',
      },
      {
        'id': 3,
        'status': 'Offline',
        'name': 'Alpine Energy Site',
        'owner': 'Liam Bennett',
        'avatar': AppImages.dummyUser,
        'location': 'Calgary, Alberta',
        'sn': '1012020000001520',
        'deviceTotal': 5,
        'capacity': '9 kW',
        'createdDate': '2024-10-12',
      },
      {
        'id': 4,
        'status': 'Faults',
        'name': 'Vancouver Rooftop',
        'owner': 'Ethan Tremblay',
        'avatar': AppImages.dummyUser,
        'location': 'Vancouver, BC',
        'sn': '1012020000001820',
        'deviceTotal': 5,
        'capacity': '28 kW',
        'createdDate': '2024-10-12',
      },
      // Add more plants as needed
    ];
    emit(state.copyWith(isLoading: false, plants: initialPlants));
  }

  void addPlant(Map<String, dynamic> plant) {
    final newPlant = {
      ...plant,
      'id': DateTime.now().millisecondsSinceEpoch, // Unique ID
    };
    final updatedPlants = List<Map<String, dynamic>>.from(state.plants ?? [])
      ..add(newPlant);
    emit(state.copyWith(plants: updatedPlants));
  }

  void updatePlant(int id, Map<String, dynamic> updatedPlant) {
    final updatedPlants = state.plants?.map((plant) {
      if (plant['id'] == id) {
        return {...plant, ...updatedPlant};
      }
      return plant;
    }).toList();
    emit(state.copyWith(plants: updatedPlants));
  }

  void deletePlant(int id) {
    final updatedPlants =
        state.plants?.where((plant) => plant['id'] != id).toList();
    emit(state.copyWith(plants: updatedPlants));
  }

  int get totalCount => state.plants?.length ?? 0;
  int get onlineCount =>
      state.plants?.where((p) => p['status'] == 'Online').length ?? 0;
  int get offlineCount =>
      state.plants?.where((p) => p['status'] == 'Offline').length ?? 0;
  int get faultsCount =>
      state.plants?.where((p) => p['status'] == 'Faults').length ?? 0;
}
