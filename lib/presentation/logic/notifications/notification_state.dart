

import '../../../data/models/notification/notification_model.dart';
import '../../../data/models/paginate/paginate.dart';

// In notification_state.dart
class NotificationState {
  final bool isLoading;           // Initial loading
  final bool isPaginationLoading; // Pagination loading
  final bool hasReachedMax;
  final String? errorMessage;
  final Paginate<NotificationModel> notificationsPaginate;
  
  // ... other fields

  NotificationState({
    this.isLoading = false,
    this.isPaginationLoading = false,
    this.hasReachedMax = false,
    this.errorMessage,
    required this.notificationsPaginate,
  });

  NotificationState copyWith({
    bool? isLoading,
    bool? isPaginationLoading,
    bool? hasReachedMax,
    String? errorMessage,
    Paginate<NotificationModel>? notificationsPaginate,
  }) {
    return NotificationState(
      isLoading: isLoading ?? this.isLoading,
      isPaginationLoading: isPaginationLoading ?? this.isPaginationLoading,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
      notificationsPaginate: notificationsPaginate ?? this.notificationsPaginate,
    );
  }

  // Update initial state
  static NotificationState initial() => NotificationState(
    notificationsPaginate: Paginate<NotificationModel>.empty(),
  );
}