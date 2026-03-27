import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/app_logger_util.dart';
import '../../../data/models/notification/notification_model.dart';
import '../../../data/models/paginate/paginate.dart';
import '../../../data/repositories/notification_repository/notification_repository.dart';
import '../../../initializer.dart';
import 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final notificationRepository = sl<NotificationRepository>();
  final ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int totalPages = 1;
  bool hasReachedMax = false;
  String searchMes = '';
  String date = '';

  NotificationCubit() : super(NotificationState.initial()) {
    setupScrollListener();
    fetchNotifications(showLoading: true);
  }

  void setupScrollListener() {
    scrollController.addListener(() {
      if (scrollController.hasClients) {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200) {
          if (!hasReachedMax && !state.isPaginationLoading && !isClosed) {
            fetchNotifications(showLoading: false);
          }
        }
      }
    });
  }

  Future<void> fetchNotifications({bool showLoading = true}) async {
    // Only set initial loading for first page
    if (showLoading && currentPage == 1) {
      if (!isClosed) {
        emit(state.copyWith(isLoading: true));
      }
    }

    // Always set pagination loading
    if (!isClosed) {
      emit(state.copyWith(isPaginationLoading: true));
    }

    final extraQuery = {
      if (searchMes.isNotEmpty) 'search': searchMes,
      if (date.isNotEmpty) 'date': date,
    };

    final userId = localStorage.getUser()?.id ?? '';
    AppLogger.info(
        'Fetching notifications for user: $userId, page: $currentPage, query: $extraQuery');

    final response = await notificationRepository.getNotifications(
      page: currentPage,
      extraQuery: extraQuery,
      userId: userId,
    );

    response.fold(
      (error) {
        AppLogger.info('Error fetching notifications: $error');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            isPaginationLoading: false,
            errorMessage: error,
          ));
        }
      },
      (paginateData) {
        totalPages = paginateData.totalPages;

        Paginate<NotificationModel> mergedPaginate;

        if (currentPage == 1) {
          mergedPaginate = paginateData;
        } else {
          final existingData = state.notificationsPaginate.data;
          final newNotifications = paginateData.getPageData(currentPage);

          final allExistingNotifications =
              state.notificationsPaginate.getCachedData();
          final existingIds = allExistingNotifications.map((n) => n.id).toSet();
          final uniqueNewNotifications = newNotifications
              .where((n) => !existingIds.contains(n.id))
              .toList();

          final updatedData =
              Map<int, List<NotificationModel>>.from(existingData);
          updatedData[currentPage] = uniqueNewNotifications;

          mergedPaginate = state.notificationsPaginate.copyWith(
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
            notificationsPaginate: mergedPaginate,
            isLoading: false,
            isPaginationLoading: false,
            errorMessage: null,
            hasReachedMax: hasReachedMax,
          ));
        }
      },
    );
  }

  void search(String mes) {
    if (isClosed) return;
    searchMes = mes;
    currentPage = 1;
    hasReachedMax = false;
    emit(state.copyWith(
      notificationsPaginate: Paginate<NotificationModel>.empty(),
    ));
    fetchNotifications(showLoading: true);
  }

  void filterByDate(String selectedDate) {
    if (isClosed) return;
    date = selectedDate;
    currentPage = 1;
    hasReachedMax = false;
    emit(state.copyWith(
      notificationsPaginate: Paginate<NotificationModel>.empty(),
    ));
    fetchNotifications(showLoading: true);
  }

  void refresh() {
    if (isClosed) return;
    currentPage = 1;
    hasReachedMax = false;
    emit(state.copyWith(
      notificationsPaginate: Paginate<NotificationModel>.empty(),
    ));
    fetchNotifications(showLoading: true);
  }

  @override
  Future<void> close() {
    scrollController.dispose();
    return super.close();
  }
}
