class UserState {
  final bool isLoading;
  final List<Map<String, dynamic>>? users;

  UserState({
    this.isLoading = false,
    this.users,
  });

  factory UserState.empty() => UserState();

  UserState copyWith({
    bool? isLoading,
    List<Map<String, dynamic>>? users,
  }) {
    return UserState(
      isLoading: isLoading ?? this.isLoading,
      users: users ?? this.users,
    );
  }
}