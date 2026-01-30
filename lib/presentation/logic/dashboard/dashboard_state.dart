import 'package:elios_app/data/models/dashboard/dashboard_count_model.dart';

class DashboardState {
  final bool isLoading;
  final List<Map<String, dynamic>>? activityLogs;
  final List<Map<String, dynamic>>? plants;
  final DashboardCountModel? dashboardCount;
  final bool isLoadingCount;
  final String? errorMessage;

  DashboardState({
    this.isLoading = false,
    this.activityLogs,
    this.plants,
    this.dashboardCount,
    this.isLoadingCount = false,
    this.errorMessage,
  });

  factory DashboardState.empty() => DashboardState();

  DashboardState copyWith({
    bool? isLoading,
    List<Map<String, dynamic>>? activityLogs,
    List<Map<String, dynamic>>? plants,
    DashboardCountModel? dashboardCount,
    bool? isLoadingCount,
    String? errorMessage,
  }) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      activityLogs: activityLogs ?? this.activityLogs,
      plants: plants ?? this.plants,
      dashboardCount: dashboardCount ?? this.dashboardCount,
      isLoadingCount: isLoadingCount ?? this.isLoadingCount,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
