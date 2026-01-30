import 'package:elios_app/presentation/logic/dashboard/dashboard_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/styles/app_images.dart'; // For avatar placeholder
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/initializer.dart';
import 'dart:async';
import 'dart:math';

import '../../../services/notification_service.dart';

class DashboardCubit extends Cubit<DashboardState> {
  Timer? _timer;
  final Random _random = Random();
  final PlantRepository _plantRepository = PlantRepository();

  DashboardCubit() : super(DashboardState.empty()) {
    _loadInitialActivityLogs();
    _recentloadInitialPlants();
    _fetchDashboardCount();
    _startTimer();
    NotificationService.sendFcmTokenToServerIfNeeded();
  }

  void _loadInitialActivityLogs() {
    emit(state.copyWith(isLoading: true));
    final initialLogs = List.generate(
      10,
      (index) => {
        'id': index + 1,
        'userName': _getRandomUserName(),
        'role': _getRandomRole(),
        'action': _getRandomAction(),
        'timestamp': DateTime.now()
            .toLocal()
            .toString()
            .split('.')[0], // e.g., 2025-09-08 12:42:00
      },
    );
    emit(state.copyWith(isLoading: false, activityLogs: initialLogs));
  }

  void _recentloadInitialPlants() {
    emit(state.copyWith(isLoading: true));
    final initialPlants = [
      {
        'id': 1,
        'status': 'Online',
        'name': 'Maple Solar Farm',
        'owner': 'Daniel Moore',
        'avatar': AppImages.dummyUser,
        'location': 'Ottawa, Ontario',
        'deviceTotal': 5,
        'capacity': '25 kW',
        'createdDate': '2025-09-01',
      },
      {
        'id': 2,
        'status': 'Offline',
        'name': 'Green Energy Park',
        'owner': 'Sarah Lee',
        'avatar': AppImages.dummyUser,
        'location': 'Toronto, Ontario',
        'deviceTotal': 3,
        'capacity': '15 kW',
        'createdDate': '2025-09-02',
      },
      {
        'id': 3,
        'status': 'Offline',
        'name': 'Sunny Hills Solar',
        'owner': 'Michael Brown',
        'avatar': AppImages.dummyUser,
        'location': 'Vancouver, BC',
        'deviceTotal': 7,
        'capacity': '30 kW',
        'createdDate': '2025-09-03',
      },
      {
        'id': 4,
        'status': 'Faults',
        'name': 'Oak Ridge Plant',
        'owner': 'Emily Davis',
        'avatar': AppImages.dummyUser,
        'location': 'Calgary, Alberta',
        'deviceTotal': 4,
        'capacity': '20 kW',
        'createdDate': '2025-09-04',
      },
      {
        'id': 5,
        'status': 'Online',
        'name': 'Maple Solar Farm',
        'owner': 'Daniel Moore',
        'avatar': AppImages.dummyUser,
        'location': 'Ottawa, Ontario',
        'deviceTotal': 5,
        'capacity': '25 kW',
        'createdDate': '2025-09-01',
      },
      {
        'id': 6,
        'status': 'Offline',
        'name': 'Green Energy Park',
        'owner': 'Sarah Lee',
        'avatar': AppImages.dummyUser,
        'location': 'Toronto, Ontario',
        'deviceTotal': 3,
        'capacity': '15 kW',
        'createdDate': '2025-09-02',
      },
    ];
    emit(state.copyWith(isLoading: false, plants: initialPlants));
  }

  Future<void> _fetchDashboardCount() async {
    emit(state.copyWith(isLoadingCount: true, errorMessage: null));

    try {
      final userId = localStorage.getUser()?.id ?? '';
      final result = await _plantRepository.getDashboardCount(userId: userId);

      result.fold(
        (error) => emit(state.copyWith(
          isLoadingCount: false,
          errorMessage: error,
        )),
        (dashboardCount) => emit(state.copyWith(
          isLoadingCount: false,
          dashboardCount: dashboardCount,
          errorMessage: null,
        )),
      );
    } catch (e) {
      emit(state.copyWith(
        isLoadingCount: false,
        errorMessage: 'Failed to fetch dashboard data: $e',
      ));
    }
  }

  Future<void> refreshDashboardCount() async {
    await _fetchDashboardCount();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (state.activityLogs != null) {
        final updatedLogs = state.activityLogs!.map((log) {
          return {
            ...log,
            'userName': _getRandomUserName(),
            'role': _getRandomRole(),
            'action': _getRandomAction(),
            'timestamp': DateTime.now().toLocal().toString().split('.')[0],
          };
        }).toList();
        emit(state.copyWith(activityLogs: updatedLogs));
      }
    });
  }

  String _getRandomUserName() {
    final names = ['John M.', 'Jane S.', 'Alice J.', 'Bob W.', 'Mike T.'];
    return names[_random.nextInt(names.length)];
  }

  String _getRandomRole() {
    final roles = ['Admin', 'Installer', 'End User', 'Manager', 'Support'];
    return roles[_random.nextInt(roles.length)];
  }

  String _getRandomAction() {
    final actions = [
      'Edited inverter settings',
      'Updated plant status',
      'Checked logs',
      'Performed maintenance',
      'Added new user'
    ];
    return actions[_random.nextInt(actions.length)];
  }

  void addPlant(Map<String, dynamic> plant) {
    final newPlant = {
      ...plant,
      'id': DateTime.now().millisecondsSinceEpoch,
      'createdDate':
          DateTime.now().toLocal().toString().split(' ')[0], // e.g., 2025-09-08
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

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
