
import 'package:elios_app/data/models/plant_model/plant_api_model.dart';
import 'package:elios_app/data/models/plant_model/plant_status.dart';
import 'package:elios_app/data/models/dashboard/dashboard_count_model.dart';
import 'package:elios_app/data/models/analytics/analytics_count_model.dart';
import 'package:elios_app/data/models/paginate/paginate.dart';

class PlantListState {
  final PlantStatus selectedStatus;
  final Paginate<PlantApiModel> plantsPaginate;
  final String searchQuery;
  final bool isLoading;
  final bool isDeleting;
  final bool hasReachedMax;
  final String? errorMessage;
  final DashboardCountModel? dashboardCounts;
  final AnalyticsCountModel? analyticsCount;
  final bool isLoadingAnalytics;
  final Map<String, dynamic>? plantFilters;

  const PlantListState({
    this.selectedStatus = PlantStatus.all,
    required this.plantsPaginate,
    this.searchQuery = '',
    this.isLoading = false,
    this.isDeleting = false,
    this.hasReachedMax = false,
    this.errorMessage,
    this.dashboardCounts,
    this.analyticsCount,
    this.isLoadingAnalytics = false,
    this.plantFilters,
  });

  factory PlantListState.initial() {
    return PlantListState(
      plantsPaginate: Paginate<PlantApiModel>.empty(),
      dashboardCounts: null,
      analyticsCount: null,
      isLoadingAnalytics: false,
      plantFilters: null,
    );
  }

  // Convenience getter to access plants as a list
  List<PlantApiModel> get plants => plantsPaginate.getCachedData();

  // Convenience getter to access counts as a map (for backward compatibility)
  Map<PlantStatus, int> get counts => {
        PlantStatus.all: plantsPaginate.totalCount,
        PlantStatus.online: 0, // Will be calculated from plants list
        PlantStatus.offline: 0, // Will be calculated from plants list
        PlantStatus.faults: 0, // Will be calculated from plants list
      };

  PlantListState copyWith({
    PlantStatus? selectedStatus,
    Paginate<PlantApiModel>? plantsPaginate,
    String? searchQuery,
    bool? isLoading,
    bool? isDeleting,
    bool? hasReachedMax,
    String? errorMessage,
    DashboardCountModel? dashboardCounts,
    AnalyticsCountModel? analyticsCount,
    bool? isLoadingAnalytics,
    Map<String, dynamic>? plantFilters,
    bool clearError = false,
  }) {
    return PlantListState(
      selectedStatus: selectedStatus ?? this.selectedStatus,
      plantsPaginate: plantsPaginate ?? this.plantsPaginate,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      isDeleting: isDeleting ?? this.isDeleting,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      dashboardCounts: dashboardCounts ?? this.dashboardCounts,
      analyticsCount: analyticsCount ?? this.analyticsCount,
      isLoadingAnalytics: isLoadingAnalytics ?? this.isLoadingAnalytics,
      plantFilters: plantFilters ?? this.plantFilters,
    );
  }

  @override
  String toString() {
    return 'PlantListState(selectedStatus: $selectedStatus, plants: ${plants.length}, isLoading: $isLoading, isDeleting: $isDeleting, hasError: ${errorMessage != null})';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is PlantListState &&
      other.selectedStatus == selectedStatus &&
      other.plantsPaginate == plantsPaginate &&
      other.searchQuery == searchQuery &&
      other.isLoading == isLoading &&
      other.isDeleting == isDeleting &&
      other.hasReachedMax == hasReachedMax &&
      other.errorMessage == errorMessage;
  }

  @override
  int get hashCode {
    return selectedStatus.hashCode ^
      plantsPaginate.hashCode ^
      searchQuery.hashCode ^
      isLoading.hashCode ^
      isDeleting.hashCode ^
      hasReachedMax.hashCode ^
      errorMessage.hashCode;
  }
}