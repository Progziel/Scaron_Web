import 'package:dartz/dartz.dart';
import '../../../core/constants/app_urls.dart';
import '../../../core/utils/app_logger_util.dart';
import '../../../initializer.dart';
import '../../models/notification/notification_model.dart';
import '../../models/notification/notification_pref_model.dart';
import '../../models/paginate/paginate.dart';

class NotificationRepository {

  
  Future<Either<String, Paginate<NotificationModel>>> getNotifications({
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
      url: AppUrls.notificationList,
      extraQuery: queryParams,
    );

    if (!response.failed) {
      final rawData = response.data['data'];
      List<NotificationModel> notifications = [];

      if (rawData is Map<String, dynamic>) {
        final outerData = rawData;
        final notificationsRaw =
            outerData['notifications'] as List<dynamic>? ?? [];
        notifications = notificationsRaw.map((dynamic item) {
          if (item is Map<String, dynamic>) {
            return NotificationModel.fromJson(item);
          }
          return NotificationModel();
        }).toList();

        final currentPage = outerData['currentPage'] as int? ?? page;
        final totalPages = outerData['totalPages'] as int? ?? 1;
        final pageSize = outerData['pageSize'] as int? ?? 10;
        final total = outerData['total'] as int? ?? notifications.length;

        final paginateData = Paginate<NotificationModel>(
          currentPage: currentPage,
          totalPages: totalPages,
          pageSize: pageSize,
          totalCount: total,
          data: {currentPage: notifications},
        );

        return right(paginateData);
      } else if (rawData is List<dynamic>) {
        notifications = rawData.map((dynamic item) {
          if (item is Map<String, dynamic>) {
            return NotificationModel.fromJson(item);
          }
          return NotificationModel();
        }).toList();

        final paginateData = Paginate<NotificationModel>(
          currentPage: page,
          totalPages: 1,
          pageSize: 10,
          totalCount: notifications.length,
          data: {page: notifications},
        );

        return right(paginateData);
      } else {
        return right(Paginate<NotificationModel>.empty());
      }
    }
    return left(response.message);
  }

  // Fetch notification preferences
  Future<Either<String, NotificationPreferencesModel>>
      getNotificationPreferences({
    required String userId,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getNotificationPreference,
      extraQuery: {'userId': userId},
    );

    if (!response.failed) {
      AppLogger.success(
          'Get Notification Preferences Response: ${response.data}');
      return right(NotificationPreferencesModel.fromJson(response.data));
    }
    AppLogger.error('Get Notification Preferences Failed: ${response.message}');
    return left(response.message);
  }

  // Update notification preferences
  Future<Either<String, NotificationPreferencesModel>>
      updateNotificationPreferences({
    required String userId,
    required NotificationPreferencesModel preferences,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.updateNotificationPreference,
      data: preferences.toJson(),
    );

    if (!response.failed) {
      AppLogger.success(
          'Update Notification Preferences Response: ${response.data}');
      return right(NotificationPreferencesModel.fromJson(response.data));
    }
    AppLogger.error(
        'Update Notification Preferences Failed: ${response.message}');
    return left(response.message);
  }
}
