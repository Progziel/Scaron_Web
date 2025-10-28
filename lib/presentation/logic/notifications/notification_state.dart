class NotificationState {
  bool isLoading;

  NotificationState({
    this.isLoading = false,
  });

  factory NotificationState.empty() => NotificationState();

  copyWith({
    bool? isLoading,
  }) =>
      NotificationState(isLoading: isLoading ?? this.isLoading);
}
