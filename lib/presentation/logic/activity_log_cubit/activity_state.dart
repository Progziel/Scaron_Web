import 'package:elios_app/data/models/paginate/paginate.dart';
import 'package:elios_app/data/models/activity_model/activity_log_model.dart';

class ActivityLogState {
  final bool isLoading;
  final bool isPaginationLoading;
  final bool hasReachedMax;
  final String? errorMessage;
  final Paginate<ActivityLogModel> logsPaginate;
  final String searchQuery;
  final String dateFilter;
  final Map<String, dynamic>? logsFilters;

  ActivityLogState({
    this.isLoading = false,
    this.isPaginationLoading = false,
    this.hasReachedMax = false,
    this.errorMessage,
    required this.logsPaginate,
    this.searchQuery = '',
    this.dateFilter = '',
    this.logsFilters,
  });

  ActivityLogState copyWith({
    bool? isLoading,
    bool? isPaginationLoading,
    bool? hasReachedMax,
    String? errorMessage,
    Paginate<ActivityLogModel>? logsPaginate,
    String? searchQuery,
    String? dateFilter,
    Map<String, dynamic>? logsFilters,
  }) {
    return ActivityLogState(
      isLoading: isLoading ?? this.isLoading,
      isPaginationLoading: isPaginationLoading ?? this.isPaginationLoading,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
      logsPaginate: logsPaginate ?? this.logsPaginate,
      searchQuery: searchQuery ?? this.searchQuery,
      dateFilter: dateFilter ?? this.dateFilter,
      logsFilters: logsFilters ?? this.logsFilters,
    );
  }

  static ActivityLogState initial() => ActivityLogState(
        logsPaginate: Paginate<ActivityLogModel>.empty(),
        searchQuery: '',
        dateFilter: '',
        logsFilters: null,
      );
}
