import 'package:bloc/bloc.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/initializer.dart';

import 'plant_device_detail_state.dart';

class DeviceFlowDetailCubit extends Cubit<DeviceFlowDetailState> {
  final  _repository = sl<PlantRepository>();

  DeviceFlowDetailCubit() : super(DeviceFlowDetailState.initial());

  Future<void> fetchDeviceDetails({required String sn}) async {
    emit(DeviceFlowDetailState(isLoading: true));
    final result = await _repository.getDeviceDetails(sn: sn);
    result.fold(
      (failure) => emit(DeviceFlowDetailState(errorMessage: failure)),
      (success) => emit(DeviceFlowDetailState(details: success)),
    );
  }

  void refreshDeviceDetails({required String sn}) {
    fetchDeviceDetails(sn: sn);
  }
}