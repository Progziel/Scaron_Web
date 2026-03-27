import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';

import 'package:elios_app/initializer.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';

import '../../models/user_model/user_model.dart';
import '../../models/user_model/user_list_model.dart';

class UserRepository {
  
  Future<Either<String, UserModel>> getUserById({
    required String userId,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getUserDetailById,
      extraQuery: {'userId': userId},
    );

    if (!response.failed) {
      final user = UserModel.fromJson(response.data["data"]);
      localStorage.setUser(user);
      return right(user);
    }
    return left(response.message);
  }

  // Update user details
  Future<Either<String, UserModel>> updateUser({
    required UserModel userModel,
  }) async {
    final response = await networkRepository.put(
      url: AppUrls.updateUser,
      data: userModel.toUpdateJson(),
    );

    if (!response.failed) {
      AppLogger.success('Update User Response: ${response.data}');
      return right(UserModel.fromJson(response.data["data"]));
    }
    AppLogger.error('Update User Failed: ${response.message}');
    return left(response.message);
  }

  // Fetch all user list with pagination
  Future<Either<String, (int, List<UserListModel>, int, int)>> getAllUserList({
    int page = 1,
    Map<String, dynamic>? extraQuery,
    String? userId,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'pageSize': 10,
      if (userId != null && userId.isNotEmpty) 'userId': userId,
      if (extraQuery != null) ...extraQuery,
    };

    final response = await networkRepository.get(
      url: AppUrls.allUserList,
      extraQuery: queryParams,
    );

    if (!response.failed) {
      final dataMap = response.data["data"] as Map<String, dynamic>;
      final usersList = dataMap["users"] as List<dynamic>;
      final users = usersList
          .map((json) => UserListModel.fromJson(json as Map<String, dynamic>))
          .toList();
      final totalPages = dataMap["totalPages"] as int? ?? 0;
      // ✅ EXTRACT ACTIVE/INACTIVE FROM API RESPONSE
      final activeCount = dataMap["Active"] ?? dataMap["active"] ?? 0;
      final inactiveCount = dataMap["InActive"] ?? dataMap["inactive"] ?? 0;
      return right(
          (totalPages, users, activeCount as int, inactiveCount as int));
    }
    return left(response.message);
  }

  // Delete user by user ID
  Future<Either<String, void>> deleteUser({
    required String userId,
  }) async {
    final response = await networkRepository.delete(
        url: "${AppUrls.deleteUser}?userId=${userId}");

    if (!response.failed) {
      AppLogger.success('User deleted successfully: $userId');
      return right(null);
    }
    AppLogger.error('Delete User Failed: ${response.message}');
    return left(response.message);
  }
}
