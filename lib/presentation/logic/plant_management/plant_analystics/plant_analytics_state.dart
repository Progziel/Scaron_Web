  

import '../../../../data/models/analytics/analytics_count_model.dart';

class PlantAnalyticsState {
  final bool isLoading;

  final String? errorMessage;

  final AnalyticsCountModel? analyticsCount;
  final bool isLoadingAnalytics;

  const PlantAnalyticsState({
    this.isLoading = false,
    this.errorMessage,
    this.analyticsCount,
    this.isLoadingAnalytics = false,
  });

  factory PlantAnalyticsState.initial() {
    return PlantAnalyticsState(
      analyticsCount: null,
      isLoadingAnalytics: false,
    );
  }

  PlantAnalyticsState copyWith({
    String? errorMessage,
    AnalyticsCountModel? analyticsCount,
    bool? isLoadingAnalytics,
    bool clearError = false,
  }) {
    return PlantAnalyticsState(
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      analyticsCount: analyticsCount ?? this.analyticsCount,
      isLoadingAnalytics: isLoadingAnalytics ?? this.isLoadingAnalytics,
    );
  }
}
