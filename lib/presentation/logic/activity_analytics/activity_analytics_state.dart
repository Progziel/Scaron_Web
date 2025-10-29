import 'package:elios_app/data/models/activity_analytics_model.dart';

class ActivityAnalyticsState {
  final bool isLoading;
  final String? errorMessage;
  final ActivityAnalyticsModel? analyticsData;
  final String selectedPeriod;

  ActivityAnalyticsState({
    this.isLoading = false,
    this.errorMessage,
    this.analyticsData,
    this.selectedPeriod = 'MONTHLY',
  });

  ActivityAnalyticsState copyWith({
    bool? isLoading,
    String? errorMessage,
    ActivityAnalyticsModel? analyticsData,
    String? selectedPeriod,
  }) {
    return ActivityAnalyticsState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      analyticsData: analyticsData ?? this.analyticsData,
      selectedPeriod: selectedPeriod ?? this.selectedPeriod,
    );
  }

  static ActivityAnalyticsState initial() => ActivityAnalyticsState();
}
