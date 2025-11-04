import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';

import 'package:elios_app/initializer.dart';

import 'plant_analytics_state.dart';


class PlantAnalyticsCubit extends Cubit<PlantAnalyticsState> {
  final plantRepository = sl<PlantRepository>();

  PlantAnalyticsCubit() : super(PlantAnalyticsState.initial()) {
    fetchAnalyticsCount();
  }

  Future<void> fetchAnalyticsCount() async {
    if (isClosed) return;

    emit(state.copyWith(isLoadingAnalytics: true));

    final response = await plantRepository.getAnalyticsCount();

    response.fold(
      (error) {
     
        emit(state.copyWith(
          isLoadingAnalytics: false,
          errorMessage: error,
        ));
      },
      (data) {
      
        emit(state.copyWith(
          analyticsCount: data,
          isLoadingAnalytics: false,
          errorMessage: null,
        ));
      },
    );
  }
}
