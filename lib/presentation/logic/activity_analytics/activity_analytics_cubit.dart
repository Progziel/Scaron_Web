import 'package:elios_app/data/repositories/activity_analytics/activity_analytics_repo.dart';
import 'package:elios_app/presentation/logic/activity_analytics/activity_analytics_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/initializer.dart';
import '../../../core/utils/app_logger_util.dart';

class   ActivityAnalyticsCubit extends Cubit<ActivityAnalyticsState> {
  final ActivityAnalyticsRepository activityAnalyticsRepository =
      sl<ActivityAnalyticsRepository>();

  ActivityAnalyticsCubit() : super(ActivityAnalyticsState.initial()) {
    AppLogger.info('ActivityAnalyticsCubit constructor called');
    // Load initial data
    fetchActivityAnalytics(period: 'MONTHLY');
  }

  Future<void> fetchActivityAnalytics({required String period}) async {
    if (!isClosed) {
      emit(state.copyWith(isLoading: true, errorMessage: null));
    }

    AppLogger.info('Fetching activity analytics for period: $period');

    final response = await activityAnalyticsRepository.getActivityAnalytics(
      period: period,
    );

    response.fold(
      (error) {
        AppLogger.error('Failed to fetch activity analytics: $error');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: error,
          ));
        }
      },
      (analyticsData) {
        AppLogger.info('Successfully fetched activity analytics');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            analyticsData: analyticsData,
            selectedPeriod: period,
            errorMessage: null,
          ));
        }
      },
    );
  }

  void changePeriod(String period) {
    if (state.selectedPeriod != period) {
      fetchActivityAnalytics(period: period);
    }
  }
}
