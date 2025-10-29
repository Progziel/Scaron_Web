import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'plant_flow_state.dart';

class PlantFlowCubit extends Cubit<PlantFlowState> {
  final  _plantRepository = PlantRepository();

  PlantFlowCubit() : super(PlantFlowInitial());

  Future<void> fetchDeviceList({required String plantId}) async {
    emit(PlantFlowLoading());

    final result = await _plantRepository.getDeviceList(plantId: plantId);

    result.fold(
      (error) => emit(PlantFlowError(error)),
      (rootNode) => emit(PlantFlowLoaded(rootNode)),
    );
  }

  void reset() {
    emit(PlantFlowInitial());
  }
}