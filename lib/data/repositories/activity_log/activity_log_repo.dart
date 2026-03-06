import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart' show AppUrls;
import 'package:elios_app/data/models/paginate/paginate.dart';
import 'package:elios_app/data/models/activity_model/activity_log_model.dart';
import 'package:elios_app/initializer.dart';

class ActivityLogRepository {

  
  Future<Either<String, Paginate<ActivityLogModel>>> getActivityLogs({
    int page = 1,
    Map<String, dynamic>? extraQuery,
    required String userId,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'pageSize': '10',
      'userId': userId,
      if (extraQuery != null) ...extraQuery,
    };

    try {
      final response = await networkRepository.get(
        url: AppUrls.activityLog,
        extraQuery: queryParams,
      );

      if (!response.failed) {
        final rawData = response.data['data'];
        List<ActivityLogModel> logs = [];

        if (rawData is Map<String, dynamic>) {
          final outerData = rawData;
          final logsRaw = outerData['logs'] as List<dynamic>? ?? [];
          logs = logsRaw.map((dynamic item) {
            if (item is Map<String, dynamic>) {
              return ActivityLogModel.fromJson(item);
            }
            return ActivityLogModel(); // Fallback
          }).toList();

          final currentPage = outerData['currentPage'] as int? ?? page;
          final totalPages = outerData['totalPages'] as int? ?? 1;
          final pageSize = outerData['pageSize'] as int? ?? 10;
          final total = outerData['total'] as int? ?? logs.length;

          final paginateData = Paginate<ActivityLogModel>(
            currentPage: currentPage,
            totalPages: totalPages,
            pageSize: pageSize,
            totalCount: total,
            data: {currentPage: logs},
          );

          return right(paginateData);
        } else if (rawData is List<dynamic>) {
          logs = rawData.map((dynamic item) {
            if (item is Map<String, dynamic>) {
              return ActivityLogModel.fromJson(item);
            }
            return ActivityLogModel(); // Fallback
          }).toList();

          final paginateData = Paginate<ActivityLogModel>(
            currentPage: page,
            totalPages: 1,
            pageSize: 10,
            totalCount: logs.length,
            data: {page: logs},
          );

          return right(paginateData);
        } else {
          return right(Paginate<ActivityLogModel>.empty());
        }
      }
      return left(response.message);
    } catch (e) {
      return left('Network error: $e');
    }
  }
}
