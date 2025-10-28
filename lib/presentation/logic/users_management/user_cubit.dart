import 'package:elios_app/presentation/logic/users_management/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/styles/app_images.dart'; // For avatar placeholder

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserState.empty()) {
    _loadInitialUsers();
  }

  void _loadInitialUsers() {
    emit(state.copyWith(isLoading: true));
    final initialUsers = [
      {
        'id': 1,
        'status': 'Online',
        'name': 'John Doe',
        'avatar': AppImages.dummyUser,
        'email': 'john.doe@example.com',
        'role': 'Admin',
        'department': 'IT',
        'phone': '123-456-7890',
        'createdDate': '2024-10-12',
        'assignUnder': 'User 1', // Added assignUnder field
      },
      {
        'id': 2,
        'status': 'Offline',
        'name': 'Jane Smith',
        'avatar': AppImages.dummyUser,
        'email': 'jane.smith@example.com',
        'role': 'User',
        'department': 'HR',
        'phone': '098-765-4321',
        'createdDate': '2024-10-13',
        'assignUnder': 'User 2', // Added assignUnder field
      },
      {
        'id': 3,
        'status': 'Offline',
        'name': 'Alice Johnson',
        'avatar': AppImages.dummyUser,
        'email': 'alice.j@example.com',
        'role': 'Manager',
        'department': 'Finance',
        'phone': '555-123-4567',
        'createdDate': '2024-10-14',
        'assignUnder': 'User 3', // Added assignUnder field
      },
      {
        'id': 4,
        'status': 'Faults',
        'name': 'Bob Wilson',
        'avatar': AppImages.dummyUser,
        'email': 'bob.w@example.com',
        'role': 'Support',
        'department': 'Operations',
        'phone': '444-987-6543',
        'createdDate': '2024-10-15',
        'assignUnder': 'User 4', // Added assignUnder field
      },
    ];
    emit(state.copyWith(isLoading: false, users: initialUsers));
  }

  void addUser(Map<String, dynamic> user) {
    final newUser = {
      ...user,
      'id': DateTime.now().millisecondsSinceEpoch,
      'assignUnder': 'User 1', // Default assignUnder value
    };
    final updatedUsers = List<Map<String, dynamic>>.from(state.users ?? [])
      ..add(newUser);
    emit(state.copyWith(users: updatedUsers));
  }

  void updateUser(int id, Map<String, dynamic> updatedUser) {
    final updatedUsers = state.users?.map((user) {
      if (user['id'] == id) {
        return {...user, ...updatedUser};
      }
      return user;
    }).toList();
    emit(state.copyWith(users: updatedUsers));
  }

  void deleteUser(int id) {
    final updatedUsers = state.users?.where((user) => user['id'] != id).toList();
    emit(state.copyWith(users: updatedUsers));
  }

  int get totalCount => state.users?.length ?? 0;
  int get onlineCount => state.users?.where((u) => u['status'] == 'Online').length ?? 0;
  int get offlineCount => state.users?.where((u) => u['status'] == 'Offline').length ?? 0;
  int get faultsCount => state.users?.where((u) => u['status'] == 'Faults').length ?? 0;
}