class DashboardState {
  final bool isLoading;
  final List<Map<String, dynamic>>? activityLogs;
  final List<Map<String, dynamic>>? plants;

  DashboardState({
    this.isLoading = false,
    this.activityLogs,
    this.plants,
  });

  factory DashboardState.empty() => DashboardState();

  DashboardState copyWith({
    bool? isLoading,
    List<Map<String, dynamic>>? activityLogs,
    List<Map<String, dynamic>>? plants,
  }) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      activityLogs: activityLogs ?? this.activityLogs,
      plants: plants ?? this.plants,
    );
  }
}