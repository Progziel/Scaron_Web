import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/data/models/plant_model/plant_api_model.dart';
import 'package:elios_app/data/models/plant_model/plant_status.dart';
import 'package:elios_app/data/models/paginate/paginate.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_state.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';

class PlantListCubit extends Cubit<PlantListState> {
  final plantRepository = sl<PlantRepository>();
  final ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int totalPages = 1;
  int pageSize = 10; // Dynamic page size
  bool hasReachedMax = false;
  bool isPageNavigation = false; // Track if user is navigating pages
  String searchQuery = '';
  PlantStatus selectedStatus = PlantStatus.all;

  PlantListCubit() : super(PlantListState.initial()) {
    fetchPlants(showLoading: true);
    fetchDashboardCounts(); // Add this call to fetch dynamic stats on init
    fetchAnalyticsCount(); // Fetch analytics count on init
    setupScrollListener();
  }

  void setupScrollListener() {
    // Disabled infinite scroll - pagination is now handled by page navigation only
    // scrollController.addListener(() {
    //   if (scrollController.hasClients && !isClosed) {
    //     final position = scrollController.position;
    //     final maxScroll = position.maxScrollExtent;
    //     final currentScroll = position.pixels;
    //
    //     // Trigger when user scrolls within 300px of the bottom
    //     if (currentScroll >= maxScroll - 300) {
    //       if (!hasReachedMax && !state.isLoading) {
    //         // Increase page size when scrolling
    //         pageSize += 10;
    //         AppLogger.info('Loading more plants: page $currentPage, pageSize: $pageSize');
    //         fetchPlants(showLoading: false);
    //       }
    //     }
    //   }
    // });
  }

  // Method to go to specific page
  void goToPage(int page) {
    if (isClosed || page < 1 || page > totalPages) return;
    currentPage = page;
    hasReachedMax = false;
    isPageNavigation = true; // Set flag for page navigation
    // Clear plants and fetch fresh data for the selected page
    emit(state.copyWith(plantsPaginate: Paginate<PlantApiModel>.empty()));
    fetchPlants(showLoading: true);
  }

// Add this method to your PlantListCubit class:
  Future<void> deletePlant({
    required String autoId,
    required String memberId,
  }) async {
    if (isClosed) return;

    // Show loading state (optional)
    emit(state.copyWith(isDeleting: true));

    final response = await plantRepository.deletePlant(
      autoId: autoId,
      memberId: memberId,
    );

    if (isClosed) return;

    response.fold(
      (error) {
        AppLogger.error('Error deleting plant: $error');
        emit(state.copyWith(
          isDeleting: false,
          errorMessage: error,
        ));
      },
      (success) {
        AppLogger.info('Plant deleted successfully');

        // Reset pagination and refresh list
        currentPage = 1;
        hasReachedMax = false;

        emit(state.copyWith(
          isDeleting: false,
          errorMessage: null,
        ));

        // Refresh the plant list
        refresh();
      },
    );
  }

  Future<void> fetchPlants({bool showLoading = true}) async {
    if (showLoading) {
      if (!isClosed) {
        emit(state.copyWith(isLoading: true));
      }
    }

    // Map status to API filter with UPPERCASE format
    String? statusFilter;
    switch (selectedStatus) {
      case PlantStatus.online:
        statusFilter = 'ONLINE';
        break;
      case PlantStatus.offline:
        statusFilter = 'OFFLINE';
        break;
      case PlantStatus.faults:
        statusFilter = 'FAULT';
        break;
      default:
        statusFilter = null; // Don't send status param for 'all'
    }

    final extraQuery = {
      if (searchQuery.isNotEmpty) 'search': searchQuery,
      if (statusFilter != null) 'status': statusFilter,
      if (state.plantFilters != null) ...state.plantFilters!,
    };

    final response = await plantRepository.getPlants(
      page: currentPage,
      pageSize: pageSize,
      extraQuery: extraQuery,
      userId: localStorage.getUser()?.id,
    );

    response.fold(
      (error) {
        AppLogger.info('Error fetching plants: $error');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: error,
          ));
        }
      },
      (paginateData) {
        totalPages = paginateData.totalPages;

        // Always show only current page data (no infinite scroll)
        final mergedPaginate = paginateData;
        isPageNavigation = false; // Reset flag

        hasReachedMax = currentPage >= totalPages;

        if (!isClosed) {
          emit(state.copyWith(
            plantsPaginate: mergedPaginate,
            isLoading: false,
            errorMessage: null,
            hasReachedMax: hasReachedMax,
          ));
        }
      },
    );
  }

  // Add this new method to fetch dashboard counts
  Future<void> fetchDashboardCounts() async {
    if (isClosed) return;
    final response = await plantRepository.getDashboardCount(
      userId: localStorage.getUser()?.id,
    );

    response.fold(
      (error) {
        AppLogger.info('Error fetching dashboard counts: $error');
        emit(state.copyWith(
          errorMessage: error,
        ));
      },
      (data) {
        emit(state.copyWith(
          dashboardCounts: data,
          errorMessage: null,
        ));
      },
    );
  }

  // Add method to fetch analytics count
  Future<void> fetchAnalyticsCount() async {
    if (isClosed) return;

    emit(state.copyWith(isLoadingAnalytics: true));

    final response = await plantRepository.getAnalyticsCount(
      userId: localStorage.getUser()?.id,
    );

    response.fold(
      (error) {
        AppLogger.error('Error fetching analytics count: $error');
        emit(state.copyWith(
          isLoadingAnalytics: false,
          errorMessage: error,
        ));
      },
      (data) {
        AppLogger.info(
            'Analytics count received: currentPower=${data.currentPower}, totalGeneration=${data.totalGeneration}, todayGeneration=${data.todayGeneration}, totalKwp=${data.totalKwp}');
        emit(state.copyWith(
          analyticsCount: data,
          isLoadingAnalytics: false,
          errorMessage: null,
        ));
      },
    );
  }

  void applyPlantFilters(Map<String, dynamic> filters) {
    if (isClosed) return;
    currentPage = 1;
    pageSize = 10; // Reset page size
    hasReachedMax = false;
    emit(state.copyWith(
      plantsPaginate: Paginate<PlantApiModel>.empty(),
      plantFilters: filters..removeWhere((key, value) => value == null),
    ));
    fetchPlants(showLoading: true);
  }

  void filterByStatus(PlantStatus status) {
    if (isClosed) return;
    selectedStatus = status;
    currentPage = 1;
    pageSize = 10; // Reset page size
    hasReachedMax = false;
    emit(state.copyWith(
      plantsPaginate: Paginate<PlantApiModel>.empty(),
      selectedStatus: status,
    ));
    fetchPlants(showLoading: true);
  }

  void search(String query) {
    if (isClosed) return;
    searchQuery = query;
    currentPage = 1;
    pageSize = 10; // Reset page size
    hasReachedMax = false;
    emit(state.copyWith(
      plantsPaginate: Paginate<PlantApiModel>.empty(),
      plantFilters: null,
    ));
    fetchPlants(showLoading: true);
  }

  void resetPlantFilters() {
    if (isClosed) return;
    currentPage = 1;
    pageSize = 10; // Reset page size
    hasReachedMax = false;
    emit(state.copyWith(
      plantsPaginate: Paginate<PlantApiModel>.empty(),
      plantFilters: null, // Clear filters
    ));
    fetchPlants(showLoading: true);
  }

  void refresh() {
    if (isClosed) return;
    currentPage = 1;
    pageSize = 10; // Reset page size
    hasReachedMax = false;
    emit(state.copyWith(
      plantsPaginate: Paginate<PlantApiModel>.empty(),
      plantFilters: null,
    ));
    fetchPlants(showLoading: true);
    fetchDashboardCounts(); // Add this to refresh stats too
    fetchAnalyticsCount(); // Refresh analytics count too
  }

  @override
  Future<void> close() {
    scrollController.dispose();
    return super.close();
  }
}
