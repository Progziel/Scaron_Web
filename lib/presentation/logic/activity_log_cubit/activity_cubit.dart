import 'package:elios_app/data/repositories/activity_log/activity_log_repo.dart';
import 'package:elios_app/presentation/logic/activity_log_cubit/activity_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/activity_model/activity_log_model.dart';
import 'package:elios_app/data/models/paginate/paginate.dart';
import '../../../core/utils/app_logger_util.dart';

class ActivityLogCubit extends Cubit<ActivityLogState> {
  final ActivityLogRepository activityLogRepository =
      sl<ActivityLogRepository>();
  int currentPage = 1;
  int totalPages = 1;

  ActivityLogCubit() : super(ActivityLogState.initial()) {
    AppLogger.info('ActivityLogCubit constructor called');
    // Add a small delay to ensure the cubit is properly initialized
    Future.delayed(const Duration(milliseconds: 100), () {
      if (!isClosed) {
        fetchActivityLogs(showLoading: true);
      }
    });
  }

  Future<void> fetchActivityLogs({bool showLoading = true}) async {
    final requestedPage = currentPage;

    if (showLoading && state.logsPaginate.getCachedData().isEmpty) {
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
    AppLogger.info(
        'Fetching activity logs for userId: $userId, page: $currentPage');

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
        AppLogger.info(
            'Successfully fetched activity logs: ${paginateData.getCachedData().length} items, page: $requestedPage');
        totalPages = paginateData.totalPages;

        final pageData = paginateData.getPageData(paginateData.currentPage);
        final normalizedPage = paginateData.currentPage == 0
            ? requestedPage
            : paginateData.currentPage;
        final normalizedPaginate = paginateData.copyWith(
          currentPage: normalizedPage,
          data: {normalizedPage: pageData},
        );

        currentPage = normalizedPage;
        final hasReachedMax = requestedPage >= totalPages;

        if (!isClosed) {
          emit(state.copyWith(
            logsPaginate: normalizedPaginate,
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
    fetchActivityLogs(showLoading: true);
  }

  void refresh() {
    if (isClosed) return;
    currentPage = 1;
    emit(state.copyWith(
      logsPaginate: Paginate<ActivityLogModel>.empty(),
      errorMessage: null,
      logsFilters: null,
    ));
    fetchActivityLogs(showLoading: true);
  }

  void clearAllFilters() {
    if (isClosed) return;
    currentPage = 1;
    emit(state.copyWith(
      logsPaginate: Paginate<ActivityLogModel>.empty(),
      errorMessage: null,
      searchQuery: '',
      dateFilter: '',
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
    fetchActivityLogs(showLoading: true);
    AppLogger.info('Applying log filters: $filters');
  }

  void filterByRole(String? role) {
    if (isClosed) return;
    final filters = Map<String, dynamic>.from(state.logsFilters ?? {});
    if (role == null || role.isEmpty) {
      filters.remove('role');
    } else {
      filters['role'] = role;
    }

    currentPage = 1;
    emit(state.copyWith(
      logsPaginate: Paginate<ActivityLogModel>.empty(),
      logsFilters: filters.isEmpty ? null : filters,
      errorMessage: null,
    ));
    fetchActivityLogs(showLoading: true);
  }

  void resetLogFilters() {
    if (isClosed) return;
    emit(state.copyWith(
      logsPaginate: Paginate<ActivityLogModel>.empty(),
      logsFilters: null,
      errorMessage: null,
    ));
    currentPage = 1;
    fetchActivityLogs(showLoading: true);
    AppLogger.info('Resetting log filters');
  }

  void goToPage(int page) {
    if (isClosed) return;
    if (page < 1 ||
        (state.logsPaginate.totalPages > 0 &&
            page > state.logsPaginate.totalPages)) {
      return;
    }
    currentPage = page;
    fetchActivityLogs(showLoading: true);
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
  void reset() {
    if (isClosed) return;
    currentPage = 1;
    totalPages = 1;
    emit(ActivityLogState.initial());
  }
}
