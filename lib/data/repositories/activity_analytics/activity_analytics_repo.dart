import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/data/models/activity_analytics_model.dart';
import 'package:elios_app/initializer.dart';

class ActivityAnalyticsRepository {
  Future<Either<String, ActivityAnalyticsModel>> getActivityAnalytics({
    required String period,
  }) async {
    final queryParams = {
      'period': period,
    };

    try {
      final response = await networkRepository.get(
        url: AppUrls.activityAnalytics,
        extraQuery: queryParams,
      );

      if (!response.failed) {
        final rawData = response.data['data'];
        
        if (rawData is Map<String, dynamic>) {
          final activityAnalytics = ActivityAnalyticsModel.fromJson(rawData);
          return right(activityAnalytics);
        } else {
          return left('Invalid dat a format received from server');
        }
      } else {
        return left(response.message.isNotEmpty ? response.message : 'Failed to fetch activity analytics');
      }
    } catch (e) {
      return left('Network error: ${e.toString()}');
    }
  }
}
