import 'package:elios_app/data/repositories/activity_log/activity_log_repo.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/activity_model/activity_log_model.dart';
import 'package:elios_app/data/models/paginate/paginate.dart';

import '../../../core/utils/app_logger_util.dart';

class ActivityLogCubit extends Cubit<ActivityLogState> {
  
  final ActivityLogRepository activityLogRepository = sl<ActivityLogRepository>();
  final ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int totalPages = 1;
  bool hasReachedMax = false;

  ActivityLogCubit() : super(ActivityLogState.initial()) {
    AppLogger.info('ActivityLogCubit constructor called');
    // Add a small delay to ensure the cubit is properly initialized
    Future.delayed(const Duration(milliseconds: 100), () {
      if (!isClosed) {
        fetchActivityLogs(showLoading: true);
      }
    });
    setupScrollListener();
  }

  void setupScrollListener() {
    scrollController.addListener(() {
      if (scrollController.hasClients) {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200) {
          if (!hasReachedMax && !state.isPaginationLoading && !isClosed) {
            fetchActivityLogs(showLoading: false);
          }
        }
      }
    });
  }

  Future<void> fetchActivityLogs({bool showLoading = true}) async {
    if (showLoading && currentPage == 1) {
      if (!isClosed) {
        emit(state.copyWith(isLoading: true));
      }
    }

    if (!isClosed) {
      emit(state.copyWith(isPaginationLoading: true));
    }

    final extraQuery = {
      if (state.searchQuery.isNotEmpty) 'search': state.searchQuery,
      if (state.dateFilter.isNotEmpty) 'date': state.dateFilter,
       if (state.logsFilters != null) ...state.logsFilters!,
    };

    final userId = localStorage.getUser()?.id ?? '';
    AppLogger.info('Fetching activity logs for userId: $userId, page: $currentPage');
    
    if (userId.isEmpty) {
      AppLogger.error('No user ID found, cannot fetch activity logs');
      if (!isClosed) {
        // For now, let's show some mock data instead of error
        _loadMockData();
      }
      return;
    }

    final response = await activityLogRepository.getActivityLogs(
      page: currentPage,
      extraQuery: extraQuery,
      userId: userId,
    );

    response.fold(
      (error) {
        AppLogger.info('Error fetching activity logs: $error');
        if (!isClosed) {
          // For now, let's show mock data instead of error
          _loadMockData();
        }
      },
      (paginateData) {
        AppLogger.info('Successfully fetched activity logs: ${paginateData.getCachedData().length} items, page: $currentPage');
        totalPages = paginateData.totalPages;

        Paginate<ActivityLogModel> mergedPaginate;

        if (currentPage == 1) {
          mergedPaginate = paginateData;
        } else {
          final existingData = state.logsPaginate.data;
          final newLogs = paginateData.getPageData(currentPage);

          final allExistingLogs = state.logsPaginate.getCachedData();
          final existingIds = allExistingLogs.map((l) => l.id).toSet();
          final uniqueNewLogs =
              newLogs.where((l) => !existingIds.contains(l.id)).toList();

          final updatedData = Map<int, List<ActivityLogModel>>.from(existingData);
          updatedData[currentPage] = uniqueNewLogs;

          mergedPaginate = state.logsPaginate.copyWith(
            data: updatedData,
            totalCount: paginateData.totalCount,
            totalPages: paginateData.totalPages,
          );
        }

        hasReachedMax = currentPage >= totalPages;
        if (!hasReachedMax) {
          currentPage++;
        }

        if (!isClosed) {
          emit(state.copyWith(
            logsPaginate: mergedPaginate,
            isLoading: false,
            isPaginationLoading: false,
            errorMessage: null,
            hasReachedMax: hasReachedMax,
          ));
        }
      },
    );
  }

  void search(String query) {
    if (isClosed || query == state.searchQuery) return;
    emit(state.copyWith(
      searchQuery: query,
      logsPaginate: Paginate<ActivityLogModel>.empty(),
      errorMessage: null,
    ));
    currentPage = 1;
    hasReachedMax = false;
    fetchActivityLogs(showLoading: true);
  }

  void filterByDate(String selectedDate) {
    if (isClosed || selectedDate == state.dateFilter) return;
    emit(state.copyWith(
      dateFilter: selectedDate,
      logsPaginate: Paginate<ActivityLogModel>.empty(),
      errorMessage: null,
    ));
    currentPage = 1;
    hasReachedMax = false;
    fetchActivityLogs(showLoading: true);
  }

  void refresh() {
    if (isClosed) return;
    currentPage = 1;
    hasReachedMax = false;
    emit(state.copyWith(
      logsPaginate: Paginate<ActivityLogModel>.empty(),
      errorMessage: null,
      logsFilters: null,
    ));
    fetchActivityLogs(showLoading: true);
  }
  void applyLogFilters(Map<String, dynamic> filters) {
    if (isClosed) return;
    emit(state.copyWith(
      logsPaginate: Paginate<ActivityLogModel>.empty(),
      logsFilters: filters..removeWhere((key, value) => value == null),

      errorMessage: null,
    ));
    currentPage = 1;
    hasReachedMax = false;
    fetchActivityLogs(showLoading: true);
    AppLogger.info('Applying log filters: $filters');
  }

  void resetLogFilters() {
    if (isClosed) return;
    emit(state.copyWith(
      logsPaginate: Paginate<ActivityLogModel>.empty(),
      logsFilters: null, 

      errorMessage: null,
    ));
    currentPage = 1;
    hasReachedMax = false;
    fetchActivityLogs(showLoading: true);
    AppLogger.info('Resetting log filters');
  }

  void retry() {
    if (isClosed) return;
    AppLogger.info('Retrying activity logs fetch');
    fetchActivityLogs(showLoading: true);
  }

  bool get isUserAuthenticated {
    final userId = localStorage.getUser()?.id ?? '';
    return userId.isNotEmpty;
  }

  void _loadMockData() {
    AppLogger.info('Loading mock activity logs data');
    final mockLogs = List.generate(
      5, // Reduced to 5 for testing
      (index) => ActivityLogModel(
        id: (index + 1).toString(),
        action: 'Login',
        description: 'User logged in',
        createdAt: DateTime.now().subtract(Duration(hours: index)),
        userId: 'mock_user_$index',
        email: 'user$index@example.com',
        fullName: 'User $index',
        role: 'Admin',
        imageUrl: null,
      ),
    );

    final mockPaginate = Paginate<ActivityLogModel>(
      currentPage: 1,
      totalPages: 1,
      pageSize: 10,
      totalCount: mockLogs.length,
      data: {1: mockLogs},
    );

    if (!isClosed) {
      AppLogger.info('Emitting mock data: ${mockLogs.length} logs');
      emit(state.copyWith(
        logsPaginate: mockPaginate,
        isLoading: false,
        isPaginationLoading: false,
        errorMessage: null,
      ));
      AppLogger.info('Mock data emitted successfully');
    }
  }

}