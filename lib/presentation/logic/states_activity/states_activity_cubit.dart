import 'package:elios_app/data/repositories/states_activity/states_activity_repo.dart';
import 'package:elios_app/presentation/logic/states_activity/states_activity_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/initializer.dart';

import '../../../core/utils/app_logger_util.dart';

class StatesActivityCubit extends Cubit<StatesActivityState> {
  
  final StatesActivityRepository statesActivityRepository = sl<StatesActivityRepository>();

  StatesActivityCubit() : super(StatesActivityState.initial()) {
    AppLogger.info('StatesActivityCubit constructor called');
    // Load initial data
    fetchStatesActivity();
  }

  Future<void> fetchStatesActivity() async {
    if (!isClosed) {
      emit(state.copyWith(isLoading: true, errorMessage: null));
    }

    AppLogger.info('Fetching states activity data');
    
    final response = await statesActivityRepository.getStatesActivity();

    response.fold(
      (error) {
        AppLogger.error('Failed to fetch states activity: $error');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: error,
          ));
        }
      },
      (statesActivityData) {
        AppLogger.info('Successfully fetched states activity data');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            statesActivityData: statesActivityData,
            errorMessage: null,
          ));
        }
      },
    );
  }
}
