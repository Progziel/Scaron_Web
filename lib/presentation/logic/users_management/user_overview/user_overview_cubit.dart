import 'package:bloc/bloc.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/data/repositories/user_repository/user_repository.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'user_overview_state.dart';
import 'package:elios_app/presentation/logic/reporting/device_repository.dart/device_repo.dart';

class UserOverviewCubit extends Cubit<UserOverviewState> {
  
  final _plantRepo = sl<PlantRepository>();
  final _userRepo = sl<UserRepository>();
  final _deviceRepo = DeviceRepository();

  final String userId;
  UserOverviewCubit({required this.userId}) : super(UserOverviewState.initial()) {
    loadAll();
  }

  Future<void> loadAll() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    await Future.wait([
      _fetchPlants(),
      _fetchUsers(),
      _fetchDevices('INVERTER'),
    ]);
    emit(state.copyWith(isLoading: false));
  }

  Future<void> _fetchPlants() async {
    final res = await _plantRepo.getPlants(page: 1, userId: userId);
    res.fold((e) => AppLogger.error(e), (p) => emit(state.copyWith(plants: p)));
  }

  Future<void> _fetchUsers() async {
    final res = await _userRepo.getAllUserList(page: 1, userId: userId);
    res.fold((e) => AppLogger.error(e), (tuple) {
      final (_, list, _, totalCount) = tuple;
      emit(state.copyWith(users: list));
    });
  }

  Future<void> _fetchDevices(String type) async {
    final res = await _deviceRepo.getDeviceListByType(userId: userId, type: type);
    res.fold((e) => AppLogger.error(e), (tuple) {
      final (_,   _, _, _, _, _, list) = tuple; // (totalPages, totalCount, devices)
      emit(state.copyWith(devices: list, deviceType: type));
    });
  }

  Future<void> changeDeviceType(String type) async {
    emit(state.copyWith(isLoading: true));
    await _fetchDevices(type);
    emit(state.copyWith(isLoading: false));
  }
}


