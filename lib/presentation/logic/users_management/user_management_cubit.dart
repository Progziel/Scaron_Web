import 'package:bloc/bloc.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/data/repositories/user_repository/user_repository.dart';
import 'package:elios_app/initializer.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:developer' as developer;
import '../../../data/enums/user_enums.dart';
import 'user_management_state.dart';
import 'package:elios_app/data/models/user_model/user_list_model.dart';
import 'package:elios_app/data/models/paginate/paginate.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';

class UserManagementCubit extends Cubit<UserManagementState> {
  final UserRepository userRepository = sl<UserRepository>();
  final ScrollController scrollController = ScrollController();
  Timer? _refreshTimer;

  UserManagementCubit() : super(UserManagementState.initial()) {
    if (localStorage.getBearerToken().isNotEmpty) {
      fetchUsers(showLoading: true);
    }
    setupScrollListener();
    _startAutoRefresh();
    developer.log('UserManagementCubit initialized, instance: ${hashCode}',
        name: 'UserManagementCubit');
  }

  void _startAutoRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      fetchUsers(showLoading: false);
    });
  }

  void setupScrollListener() {
    // Disabled infinite scroll - pagination is now handled by page navigation only
    // scrollController.addListener(() {
    //   if (scrollController.hasClients) {
    //     if (scrollController.position.pixels >=
    //         scrollController.position.maxScrollExtent - 200) {
    //       if (!state.hasReachedMax && !state.isPaginationLoading && !isClosed) {
    //         fetchUsers(showLoading: false);
    //         developer.log('Fetching more users, page: ${state.users.currentPage}', name: 'UserManagementCubit');
    //       }
    //     }
    //   }
    // });
  }

  // Method to go to specific page
  void goToPage(int page) {
    if (isClosed || page < 1 || page > state.users.totalPages) return;
    final emptyPaginate = Paginate<UserListModel>.empty();
    emit(state.copyWith(
      users: emptyPaginate.copyWith(currentPage: page),
    ));
    fetchUsers(showLoading: true);
  }

  Future<void> fetchUsers({bool showLoading = true}) async {
    if (showLoading && state.users.currentPage == 1) {
      if (!isClosed) {
        emit(state.copyWith(isLoading: true));
      }
    }

    if (!isClosed) {
      emit(state.copyWith(isPaginationLoading: true));
    }

    final currentPaginate = state.users;
    final currentPage =
        currentPaginate.currentPage > 0 ? currentPaginate.currentPage : 1;

    String? roleFilter;
    switch (state.selectedRole) {
      case UserFilterRole.all:
        roleFilter = '';
        break;
      case UserFilterRole.subAdmin:
        roleFilter = 'SUB_ADMIN';
        break;
      case UserFilterRole.distributor:
        roleFilter = 'DISTRIBUTOR';
        break;
      case UserFilterRole.installer:
        roleFilter = 'INSTALLER';
        break;
      case UserFilterRole.endUser:
        roleFilter = 'CUSTOMER';
        break;
    }

    final extraQuery = {
      if (state.searchQuery.isNotEmpty) 'search': state.searchQuery,
      if (roleFilter.isNotEmpty) 'role': roleFilter,
      if (state.userFilters != null) ...state.userFilters!,
    };

    developer.log(
        'Fetching users: page=$currentPage, role=$roleFilter, search=${state.searchQuery}',
        name: 'UserManagementCubit');

    final response = await userRepository.getAllUserList(
      page: currentPage,
      extraQuery: extraQuery,
      userId: localStorage.getUser()?.id,
    );

    response.fold(
      (error) {
        AppLogger.error('Error fetching users: $error');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            isPaginationLoading: false,
            errorMessage: error,
          ));
        }
      },
      (result) {
        final (totalPagesResult, usersResult, activeCount, inactiveCount) =
            result;
        final newTotalPages = totalPagesResult;

        // Always show only current page data (no infinite scroll)
        final currentPageUsers = usersResult;

        final Map<int, List<UserListModel>> newDataMap =
            <int, List<UserListModel>>{};
        newDataMap[currentPage] = currentPageUsers;

        // Get cached data for counts calculation - use current page users for now
        final roleCounts = _calculateCounts(currentPageUsers);

        // ✅ Get Active/InActive from API response (from repository)
        // Use the values from API, or fallback to existing state values
        final apiActive = activeCount > 0 ? activeCount : state.activeUserCount;
        final apiInactive =
            inactiveCount > 0 ? inactiveCount : state.inactiveUserCount;

        final newPaginate = currentPaginate.copyWith(
          totalPages: newTotalPages,
          currentPage: currentPage,
          totalCount: currentPaginate.totalCount, // Keep total count from API
          data: newDataMap,
          distributorCount: roleCounts[UserFilterRole.distributor] ?? 0,
          installerCount: roleCounts[UserFilterRole.installer] ?? 0,
          customerCount: roleCounts[UserFilterRole.endUser] ?? 0,
          onlineCount: 0,
          offlineCount: 0,
          faultCount: 0,
          standbyCount: 0,
          // ✅ SET ACTIVE/INACTIVE FROM API RESPONSE
          activeCount: apiActive,
          inactiveCount: apiInactive,
        );

        final updatedCounts = {
          UserFilterRole.all: newPaginate.totalCount,
          UserFilterRole.subAdmin: roleCounts[UserFilterRole.subAdmin] ?? 0,
          UserFilterRole.distributor:
              roleCounts[UserFilterRole.distributor] ?? 0,
          UserFilterRole.installer: roleCounts[UserFilterRole.installer] ?? 0,
          UserFilterRole.endUser: roleCounts[UserFilterRole.endUser] ?? 0,
        };

        if (!isClosed) {
          emit(state.copyWith(
            users: newPaginate,
            counts: updatedCounts,
            isLoading: false,
            isPaginationLoading: false,
            errorMessage: null,
            activeUserCount: apiActive,
            inactiveUserCount: apiInactive,
          ));
        }

        developer.log(
            'Users fetched: ${currentPageUsers.length}, totalPages: $newTotalPages',
            name: 'UserManagementCubit');
      },
    );
  }

  Future<void> deleteUser(String userId, context) async {
    if (isClosed) return;

    emit(state.copyWith(isLoading: true));

    final response = await userRepository.deleteUser(userId: userId);

    response.fold(
      (error) {
        AppLogger.error('Error deleting user: $error');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: error,
          ));
        }
      },
      (_) {
        showCustomSnackbar(
            context: context, message: 'User Deleted Successfully');
        AppLogger.success('User deleted successfully: $userId');
        refresh(); // Refresh the user list after deletion
      },
    );
  }

  void filterByStatus(UserFilterRole status) {
    if (isClosed) return;
    final emptyPaginate = Paginate<UserListModel>.empty();
    emit(state.copyWith(
      users: emptyPaginate,
      selectedRole: status,
      counts: {
        UserFilterRole.all: 0,
        UserFilterRole.subAdmin: 0,
        UserFilterRole.distributor: 0,
        UserFilterRole.installer: 0,
        UserFilterRole.endUser: 0,
      },
      isPaginationLoading: false,
    ));
    fetchUsers(showLoading: true);
    developer.log('Filtering by role: $status', name: 'UserManagementCubit');
  }

  void search(String query) {
    if (isClosed) return;
    final emptyPaginate = Paginate<UserListModel>.empty();
    emit(state.copyWith(
      users: emptyPaginate,
      searchQuery: query,
      counts: {
        UserFilterRole.all: 0,
        UserFilterRole.subAdmin: 0,
        UserFilterRole.distributor: 0,
        UserFilterRole.installer: 0,
        UserFilterRole.endUser: 0,
      },
      isPaginationLoading: false,
    ));
    fetchUsers(showLoading: true);
    developer.log('Searching users: $query', name: 'UserManagementCubit');
  }

  void refresh() {
    if (isClosed) return;
    final emptyPaginate = Paginate<UserListModel>.empty();
    emit(state.copyWith(
      users: emptyPaginate,
      counts: {
        UserFilterRole.all: 0,
        UserFilterRole.subAdmin: 0,
        UserFilterRole.distributor: 0,
        UserFilterRole.installer: 0,
        UserFilterRole.endUser: 0,
      },
      userFilters: null,
      isPaginationLoading: false,
    ));
    fetchUsers(showLoading: true);
    developer.log('Refreshing users', name: 'UserManagementCubit');
  }

  Map<UserFilterRole, int> _calculateCounts(List<UserListModel> users) {
    final counts = <UserFilterRole, int>{
      UserFilterRole.all: users.length,
      UserFilterRole.subAdmin:
          users.where((p) => p.role?.toUpperCase() == 'SUBADMIN').length,
      UserFilterRole.distributor:
          users.where((p) => p.role?.toUpperCase() == 'DISTRIBUTOR').length,
      UserFilterRole.installer:
          users.where((p) => p.role?.toUpperCase() == 'INSTALLER').length,
      UserFilterRole.endUser:
          users.where((p) => p.role?.toUpperCase() == 'CUSTOMER').length,
    };
    developer.log('User counts: $counts', name: 'UserManagementCubit');
    return counts;
  }

  List<UserFilterRole> getVisibleRoles(dynamic currentRole) {
    final normalizedRole = currentRole;

    switch (normalizedRole) {
      case UserRole.admin:
        return [
          UserFilterRole.all,
          UserFilterRole.subAdmin,
          UserFilterRole.installer,
          UserFilterRole.distributor,
          UserFilterRole.endUser,
        ];
      case UserRole.subAdmin:
        return [
          UserFilterRole.all,
          UserFilterRole.installer,
          UserFilterRole.distributor,
          UserFilterRole.endUser,
        ];
      case UserRole.installer:
        return [UserFilterRole.all];
      case UserRole.distributor:
        return [UserFilterRole.installer, UserFilterRole.endUser];
      default:
        return [UserFilterRole.all];
    }
  }

  void applyUserFilters(Map<String, dynamic> filters) {
    if (isClosed) return;
    final emptyPaginate = Paginate<UserListModel>.empty();
    emit(state.copyWith(
      users: emptyPaginate,
      userFilters: filters..removeWhere((key, value) => value == null),
      counts: {
        UserFilterRole.all: 0,
        UserFilterRole.subAdmin: 0,
        UserFilterRole.distributor: 0,
        UserFilterRole.installer: 0,
        UserFilterRole.endUser: 0,
      },
      isPaginationLoading: false,
    ));
    fetchUsers(showLoading: true);
  }

  void resetUserFilters() {
    if (isClosed) return;
    final emptyPaginate = Paginate<UserListModel>.empty();
    emit(state.copyWith(
      users: emptyPaginate,
      userFilters: null,
      counts: {
        UserFilterRole.all: 0,
        UserFilterRole.subAdmin: 0,
        UserFilterRole.distributor: 0,
        UserFilterRole.installer: 0,
        UserFilterRole.endUser: 0,
      },
      isPaginationLoading: false,
    ));
    fetchUsers(showLoading: true);
    developer.log('Resetting user filters', name: 'UserManagementCubit');
  }

  @override
  Future<void> close() {
    _refreshTimer?.cancel();
    scrollController.dispose();
    return super.close();
  }
}
