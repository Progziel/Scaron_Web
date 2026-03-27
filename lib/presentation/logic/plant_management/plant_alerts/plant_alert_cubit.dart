import 'package:bloc/bloc.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/data/repositories/third_party_repository/plant_over_view_respository.dart/plant_alert_repo.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_alerts/plant_alert_state.dart';
import 'package:flutter/widgets.dart';

class PlantAlertsCubit extends Cubit<PlantAlertsState> {
  final repository = PlantAlertRepository();

  PlantAlertsCubit() : super(const PlantAlertsState());

  final searchController = TextEditingController();
  
  Future<void> fetchAlerts({
    required String memberId,
    required String autoGroupId,
    required String selectType,
  }) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final result = await repository.getAlertPlant(
        memberId: memberId,
        autoGroupId: autoGroupId,
        selectType: selectType,
      );
      result.fold(
        (error) => emit(state.copyWith(isLoading: false, error: error)),
        (alerts) => emit(state.copyWith(isLoading: false, alerts: alerts)),
      );
    } catch (e) {
      AppLogger.error('Error fetching alerts: $e');
      emit(state.copyWith(isLoading: false, error: 'Unexpected error: $e'));
    }
  }
}
