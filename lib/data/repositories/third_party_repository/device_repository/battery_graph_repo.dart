

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_urls.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../models/device_model/device_battery_graph_model.dart';


class BatteryThirdPartyRepository {
  final Dio _dio = Dio(); // Initialize Dio instance

  BatteryThirdPartyRepository() {
    _dio.options
      ..connectTimeout = const Duration(seconds: 30)
      ..receiveTimeout = const Duration(seconds: 30);
  }

  Future<Either<String, List<DeviceBatteryGraphModel>>> getBatterGraph({
    required String sn,
    required String date,

    required int pageNo,
    required int pageSize,
    // required String sign, 
  }) async {
    try {
      final response = await _dio.get(
        '$thirdPartyBaseUrl2${AppUrls.batteryGraphUrl}',
        queryParameters: {
          'pageNo': pageNo,
          'pageSize': pageSize,
          'sn': sn,
          'date': date,
        
        },
        options: Options(
          headers: {'X-Uz-Sign': 'rGBk7HcF//MkjqLLwFR3Xn0hLloQaSeqxJVN6JJzqCpTcr4kI30lGcoZVVrTMPQ7fWo9WN68wBTXTc8W5LWlBYJ8hTT99HDMzM9HIqyBZQLVaY8ICpBATj99bR7nQ6eUDUMLv4UCbvB9D3LOWkamPve62yW2qvqCXSS1Ib7rTsaCAAkgXP+TtMpfoFufqCA+fp0xmRCxU9ksU61puMFZACpb7BQRlS7lnG+xARGJGIUwB9Eu59eNz1ZQQ1lsDfR6TJbXiaLUwZ8dEDZuSGzpmAmEvqwznEvclRB+1GR9BKhKmJhZhHDGZM+AzQaykmNffiEW8/HyT5+/wK/ZwzJKyA=='},
          contentType: 'application/json',
        ),
      );

      AppLogger.info(
        'API Request: $thirdPartyBaseUrl2${AppUrls.batteryGraphUrl}$sn/$date',
      );
      AppLogger.info('Response: ${response.data}');

      if (response.statusCode == 200 && response.data is List<dynamic>) {
        final batteryGraph = (response.data as List<dynamic>)
            .map((e) => DeviceBatteryGraphModel.fromJson(e as Map<String, dynamic>))
            .toList();
        return right(batteryGraph);
      }

      return left(
        response.data is Map<String, dynamic> && response.data['message'] != null
            ? response.data['message']
            : "Failed to fetch battery graph",
      );
    } catch (e, stackTrace) {
      AppLogger.error('Error in battery graph: $e');
      AppLogger.error('StackTrace: $stackTrace');
      return left('Unexpected error: $e');
    }
  }
}
