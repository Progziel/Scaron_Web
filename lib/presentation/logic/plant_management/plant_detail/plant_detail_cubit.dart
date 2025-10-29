import 'package:elios_app/core/utils/app_logger_util.dart';

import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/initializer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'plant_detail_state.dart';


class PlantDetailCubit extends Cubit<PlantDetailState> {
  final plantRepository = sl<PlantRepository>();
  String id;
  PlantDetailCubit({required this.id}) : super(PlantDetailState.initial()) {
    _initialize();
  }

  void _initialize() {
     fetchPlantById();
  }

  Future<void> fetchPlantById({bool showLoading = true}) async {
    if (showLoading) {
      emit(state.copyWith(isLoading: true));
    }
    final response = await plantRepository.getPlantById(
      id: id,
    );
    response.fold(
      (error) {
        AppLogger.info('Error fetching plants Info: $error');
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (result) {
        AppLogger.info('Plant Info fetched: ${result.toJson()}');
        emit(
          state.copyWith(
            isLoading: false,
            plantInfo: result,
            errorMessage: null,
          ),
        );
      },
    );
  }

  void toggleExpanded() {
    emit(state.copyWith(isExpanded: !state.isExpanded));
  }
}