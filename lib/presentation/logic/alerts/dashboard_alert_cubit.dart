import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/paginate/paginate.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'dashboard_alert_state.dart';
import 'package:elios_app/data/models/alerts_model/alert_model.dart';

class DashboardAlertCubit extends Cubit<DashboardAlertState> {
  final PlantRepository plantRepository = sl<PlantRepository>();
  final ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int totalPages = 1;
  bool hasReachedMax = false;
  String searchQuery = '';

  DashboardAlertCubit() : super(DashboardAlertState.initial()) {
    fetchAlerts(showLoading: true);
    fetchAlertsSummary();
    setupScrollListener();
  }

  void setupScrollListener() {
    scrollController.addListener(() {
      if (scrollController.hasClients) {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200) {
          if (!hasReachedMax && !state.isLoading && !isClosed) {
            fetchAlerts(showLoading: false);
          }
        }
      }
    });
  }

  Future<void> fetchAlerts({bool showLoading = true}) async {
    if (showLoading) {
      if (!isClosed) {
        emit(state.copyWith(isLoading: true));
      }
    }

    final extraQuery = {
      if (searchQuery.isNotEmpty) 'search': searchQuery,
    };

    final response = await plantRepository.getPlantAlerts(
      page: currentPage,
      extraQuery: extraQuery,
      userId: localStorage.getUser()?.id ?? '',
    );

    response.fold(
      (error) {
        AppLogger.info('Error fetching alerts: $error');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: error,
          ));
        }
      },
      (paginateData) {
        totalPages = paginateData.totalPages;
        
        // Merge pagination data if loading more pages
        Paginate<AlertModel> mergedPaginate;
        
        if (currentPage == 1) {
          // First page - use data as is
          mergedPaginate = paginateData;
        } else {
          // Get existing alerts
          final existingAlerts = state.alerts;
          final newAlerts = paginateData.getPageData(paginateData.currentPage);
          
          // Merge only unique alerts based on their id or goodsID
          final existingIds = existingAlerts.map((a) => a.goodsID).toSet();
          final newUniqueAlerts = newAlerts.where((a) => !existingIds.contains(a.goodsID)).toList();
          final allAlerts = [...existingAlerts, ...newUniqueAlerts];
          
          // Create updated paginate with merged data and preserve counts from API
          mergedPaginate = paginateData.copyWith(
            data: {1: allAlerts}, // Store all alerts in page 1 for cached list
            totalCount: paginateData.totalCount,
          );
        }

        hasReachedMax = currentPage >= totalPages;
        if (!hasReachedMax) {
          currentPage++;
        }

        if (!isClosed) {
          emit(state.copyWith(
            alertsPaginate: mergedPaginate,
            isLoading: false,
            errorMessage: null,
            hasReachedMax: hasReachedMax,
          ));
        }
      },
    );
  }

  void search(String query) {
    if (isClosed) return;
    searchQuery = query;
    currentPage = 1;
    hasReachedMax = false;
    emit(state.copyWith(
      alertsPaginate: Paginate<AlertModel>.empty(),
    ));
    fetchAlerts(showLoading: true);
  }

  void refresh() {
    if (isClosed) return;
    currentPage = 1;
    hasReachedMax = false;
    emit(state.copyWith(
      alertsPaginate: Paginate<AlertModel>.empty(),
    ));
    fetchAlerts(showLoading: true);
    fetchAlertsSummary();
  }

  Future<void> fetchAlertsSummary({String? period}) async {
    if (isClosed) return;
    
    final selectedPeriod = period ?? state.period;
    
    emit(state.copyWith(isLoadingSummary: true, period: selectedPeriod));
    
    final response = await plantRepository.getAlertsSummary(period: selectedPeriod);
    
    if (isClosed) return;
    
    response.fold(
      (error) {
        AppLogger.info('Error fetching alerts summary: $error');
        emit(state.copyWith(
          isLoadingSummary: false,
        ));
      },
      (summary) {
        emit(state.copyWith(
          alertsSummary: summary,
          isLoadingSummary: false,
        ));
      },
    );
  }

  void updatePeriod(String period) {
    if (isClosed) return;
    fetchAlertsSummary(period: period);
  }

  @override
  Future<void> close() {
    scrollController.dispose();
    return super.close();
  }
}