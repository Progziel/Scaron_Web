import 'package:elios_app/presentation/logic/add_device/add_device_state.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/data/repositories/add_device/add_device_repo.dart';
import 'package:elios_app/data/models/plant_model/plant_user_list_model.dart';  
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/utils.dart';

class AddDeviceCubit extends Cubit<AddDeviceState> {
  final AddDeviceRepo addDeviceRepo = AddDeviceRepo();

  late final TextEditingController _serialNumberController;
  late final TextEditingController _dsnController;

  AddDeviceCubit() : super(AddDeviceState.initial()) {
    _serialNumberController = TextEditingController();
    _dsnController = TextEditingController();
  }

  TextEditingController get serialNumberController => _serialNumberController;
  TextEditingController get dsnController => _dsnController;

  void updateSerialNumber(String sn) {
    emit(state.copyWith(sn: sn));
  }

  void updateDSN(String dsn) {
    emit(state.copyWith(dsn: dsn));
  }

  void updateDeviceType(String type) {
    emit(state.copyWith(deviceType: type));
    // Clear DSN when device type changes to BATTERY
    if (type == 'BATTERY') {
      _dsnController.clear();
      emit(state.copyWith(deviceType: type, dsn: ''));
    }
  }

  void updateSelectedUser(String userId) {
    emit(state.copyWith(selectedUser: userId));
  }

  void updateUserList(List<PlantListModel> list) {
    emit(state.copyWith(userList: list));
  }

  Future<void> loadPlants(BuildContext context) async {
    final plantCubit = context.read<PlantListCubit>();
    plantCubit.refresh();
  }

  Future<void> onAddDevice(
    
    BuildContext context,
    String sn,
    String deviceType,
    String selectedPlantId,
  ) async {
    emit(state.copyWith(isLoading: true));

    final response = await addDeviceRepo.addDevice(
      plantId: selectedPlantId,
      sn: sn,
      deviceType: deviceType,
      dsn: deviceType == 'INVERTER' ? state.dsn : null,
    );

    response.fold(
      (error) {
        AppLogger.error('Error adding device: $error');
        showCustomSnackbar(
          context: context,
          message: error,
          type: SnackbarType.error,
        );
        emit(state.copyWith(isLoading: false));
      },
      (success) {
        AppLogger.success(StringKeys.deviceSuccess);
        showCustomSnackbar(
          context: context,
          message: StringKeys.deviceSuccess,
          type: SnackbarType.success,
        );
        emit(state.copyWith(
          isLoading: false,
          errorMessage: null, // Clear any previous error
        ));
        AppLogger.success('Device added successfully: ${success.sn}');
      },
    );
  }

  void reset() {
    _serialNumberController.clear();
    _dsnController.clear();
    emit(AddDeviceState.initial());
    AppLogger.info('AddDeviceCubit reset, instance: $hashCode');
  }

  @override
  Future<void> close() {
    _serialNumberController.dispose();
    _dsnController.dispose();
    return super.close();
  }
}
