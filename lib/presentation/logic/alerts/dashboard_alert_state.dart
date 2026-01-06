import 'package:elios_app/data/models/paginate/paginate.dart';
import 'package:elios_app/data/models/alerts_model/alert_model.dart';
import 'package:elios_app/data/models/alerts_model/alerts_summary_model.dart';

class DashboardAlertState {
  final bool isLoading;
  final Paginate<AlertModel> alertsPaginate;
  final bool hasReachedMax;
  final String? errorMessage;
  final String searchQuery;
  final AlertsSummaryModel? alertsSummary;
  final bool isLoadingSummary;
  final String period; // 'daily', 'monthly', 'yearly'

  const DashboardAlertState({
    this.isLoading = false,
    required this.alertsPaginate,
    this.hasReachedMax = false,
    this.errorMessage,
    this.searchQuery = '',
    this.alertsSummary,
    this.isLoadingSummary = false,
    this.period = 'daily',
  });

  factory DashboardAlertState.initial() {
    return DashboardAlertState(
      alertsPaginate: Paginate<AlertModel>.empty(),
    );
  }

  // Convenience getter to access alerts as a list
  List<AlertModel> get alerts => alertsPaginate.getCachedData();

  DashboardAlertState copyWith({
    bool? isLoading,
    Paginate<AlertModel>? alertsPaginate,
    bool? hasReachedMax,
    String? errorMessage,
    String? searchQuery,
    AlertsSummaryModel? alertsSummary,
    bool? isLoadingSummary,
    String? period,
  }) {
    return DashboardAlertState(
      isLoading: isLoading ?? this.isLoading,
      alertsPaginate: alertsPaginate ?? this.alertsPaginate,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
      alertsSummary: alertsSummary ?? this.alertsSummary,
      isLoadingSummary: isLoadingSummary ?? this.isLoadingSummary,
      period: period ?? this.period,
    );
  }
}
