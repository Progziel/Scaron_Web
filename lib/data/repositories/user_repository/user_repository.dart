import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';

import 'package:elios_app/initializer.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';

import '../../models/user_model/user_model.dart';
import '../../models/user_model/user_list_model.dart';

class UserRepository {
  // Fetch user details by user ID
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
    required String userId,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'pageSize': 10,
      'userId': userId,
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
      return right((totalPages, users, activeCount as int, inactiveCount as int));
    }
    return left(response.message);
  }

  // Delete user by user ID
  Future<Either<String, void>> deleteUser({
    required String userId,
  }) async {
    final response = await networkRepository.delete(
      url: "${AppUrls.deleteUser}?userId=${userId}"
     
    );

    if (!response.failed) {
      AppLogger.success('User deleted successfully: $userId');
      return right(null);
    }
    AppLogger.error('Delete User Failed: ${response.message}');
    return left(response.message);
  }

  // Fetch notifications with pagination
  // Future<Either<String, Paginate<NotificationModel>>> getNotifications({
  //   int page = 1,
  //   Map<String, dynamic>? extraQuery,
  //   required String userId,
  // }) async {
  //   final queryParams = {
  //     'page': page.toString(),
  //     'pageSize': 10,
  //     'userId': userId,
  //     if (extraQuery != null) ...extraQuery,
  //   };

  //   final response = await networkRepository.get(
  //     url: AppUrls.notificationList,
  //     extraQuery: queryParams,
  //   );

  //   if (!response.failed) {
  //     final rawData = response.data['data'];
  //     List<NotificationModel> notifications = [];

  //     if (rawData is Map<String, dynamic>) {
  //       final outerData = rawData;
  //       final notificationsRaw = outerData['notifications'] as List<dynamic>? ?? [];
  //       notifications = notificationsRaw.map((dynamic item) {
  //         if (item is Map<String, dynamic>) {
  //           return NotificationModel.fromJson(item);
  //         }
  //         return NotificationModel();
  //       }).toList();

  //       final currentPage = outerData['currentPage'] as int? ?? page;
  //       final totalPages = outerData['totalPages'] as int? ?? 1;
  //       final pageSize = outerData['pageSize'] as int? ?? 10;
  //       final total = outerData['total'] as int? ?? notifications.length;

  //       final paginateData = Paginate<NotificationModel>(
  //         currentPage: currentPage,
  //         totalPages: totalPages,
  //         pageSize: pageSize,
  //         totalCount: total,
  //         data: {currentPage: notifications},
  //       );

  //       return right(paginateData);
  //     } else if (rawData is List<dynamic>) {
  //       notifications = rawData.map((dynamic item) {
  //         if (item is Map<String, dynamic>) {
  //           return NotificationModel.fromJson(item);
  //         }
  //         return NotificationModel();
  //       }).toList();

  //       final paginateData = Paginate<NotificationModel>(
  //         currentPage: page,
  //         totalPages: 1,
  //         pageSize: 10,
  //         totalCount: notifications.length,
  //         data: {page: notifications},
  //       );

  //       return right(paginateData);
  //     } else {
  //       return right(Paginate<NotificationModel>.empty());
  //     }
  //   }
  //   return left(response.message);
  // }

  // // Fetch notification preferences
  // Future<Either<String, NotificationPreferencesModel>> getNotificationPreferences({
  //   required String userId,
  // }) async {
  //   final response = await networkRepository.get(
  //     url: AppUrls.getNotificationPreference,
  //     extraQuery: {'userId': userId},
  //   );

  //   if (!response.failed) {
  //     AppLogger.success('Get Notification Preferences Response: ${response.data}');
  //     return right(NotificationPreferencesModel.fromJson(response.data));
  //   }
  //   AppLogger.error('Get Notification Preferences Failed: ${response.message}');
  //   return left(response.message);
  // }

  // // Update notification preferences
  // Future<Either<String, NotificationPreferencesModel>> updateNotificationPreferences({
  //   required String userId,
  //   required NotificationPreferencesModel preferences,
  // }) async {
  //   final response = await networkRepository.post(
  //     url: AppUrls.updateNotificationPreference,
  //     data: preferences.toJson(),
  //   );

  //   if (!response.failed) {
  //     AppLogger.success('Update Notification Preferences Response: ${response.data}');
  //     return right(NotificationPreferencesModel.fromJson(response.data));
  //   }
  //   AppLogger.error('Update Notification Preferences Failed: ${response.message}');
  //   return left(response.message);
  // }
}