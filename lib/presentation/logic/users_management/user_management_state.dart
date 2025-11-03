import 'package:elios_app/data/models/paginate/paginate.dart';
import '../../../data/enums/user_enums.dart';
import '../../../data/models/user_model/user_list_model.dart';
class UserManagementState {
  final UserFilterRole selectedRole;
  final Paginate<UserListModel> users;
  final Map<UserFilterRole, int> counts;
  final String searchQuery;
  final bool isLoading;              // Initial loading
  final bool isPaginationLoading;    // Pagination loading
  final String? errorMessage;
  final Map<String, dynamic>? userFilters;
  final int activeUserCount;
  final int inactiveUserCount;

  UserManagementState({
    this.selectedRole = UserFilterRole.all,
    required this.users,
    required this.counts,
    this.searchQuery = '',
    this.isLoading = false,
    this.isPaginationLoading = false,
    this.errorMessage,
    this.userFilters,
    this.activeUserCount = 0,
    this.inactiveUserCount = 0,
  });

  bool get hasReachedMax => users.currentPage > users.totalPages;

  factory UserManagementState.initial() {
    return UserManagementState(
      users: Paginate<UserListModel>.empty(),
      counts: {
        UserFilterRole.all: 0,
        UserFilterRole.subAdmin: 0,
        UserFilterRole.distributor: 0,
        UserFilterRole.installer: 0,
        UserFilterRole.endUser: 0,
      },
      userFilters: null,
      activeUserCount: 0,
      inactiveUserCount: 0,
    );
  }

  UserManagementState copyWith({
    UserFilterRole? selectedRole,
    Paginate<UserListModel>? users,
    Map<UserFilterRole, int>? counts,
    String? searchQuery,
    bool? isLoading,
    bool? isPaginationLoading,
    String? errorMessage,
    Map<String, dynamic>? userFilters,
    int? activeUserCount,
    int? inactiveUserCount,
  }) {
    return UserManagementState(
      selectedRole: selectedRole ?? this.selectedRole,
      users: users ?? this.users,
      counts: counts ?? this.counts,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      isPaginationLoading: isPaginationLoading ?? this.isPaginationLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      userFilters: userFilters ?? this.userFilters,
      activeUserCount: activeUserCount ?? this.activeUserCount,
      inactiveUserCount: inactiveUserCount ?? this.inactiveUserCount,
    );
  }
}