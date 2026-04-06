import 'package:dartz/dartz.dart';

import '../../../../core/constants/app_urls.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../initializer.dart';
import '../../../models/device_model/device_battery_graph_model.dart';
import '../../../models/device_model/device_battery_detail_model.dart';

class BatteryThirdPartyRepository {
  Future<Either<String, DeviceBatteryDetailModel>> getBatteryDetail({
    required String sn,
  }) async {
    try {
      final url = '${AppUrls.getBatteryDetailUrl}?sn=$sn';
      final response = await networkRepository.get(
        url: url,
      );

      print('=========== BATTERY API DEBUG ===========');
      print('URL: $url');
      print('RESPONSE RAW: ${response.data}');
      print('=========================================');

      AppLogger.info('API Request: GET $url');
      AppLogger.info('Response: ${response.data}');

      if (!response.failed && response.data != null) {
        final respData = response.data as Map<String, dynamic>;
        if ((respData['success'] == true && respData['result'] != null) ||
            (respData['status'] == 'success' && respData['data'] != null)) {
          final result = (respData['result'] ?? respData['data']) as Map<String, dynamic>;
          return right(DeviceBatteryDetailModel.fromJson(result));
        }
      }

      String errorMessage = "Failed to fetch battery details";
      if (response.data != null && response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;
        errorMessage = data['message']?.toString() ?? response.message;
      } else if (response.message.isNotEmpty) {
        errorMessage = response.message;
      }

      return left(errorMessage);
    } catch (e, stackTrace) {
      print('=========== BATTERY API ERROR ===========');
      print(e);
      print(stackTrace);
      print('=========================================');
      return left('Unexpected error: $e');
    }
  }

  Future<Either<String, List<DeviceBatteryGraphModel>>> getBatterGraph({
    required String sn,
    required String date,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.batteryGraphUrl,
      useFormUrlEncoded: true,
      data: {
        'sn': sn,
        'date': date,
      },
    );

    AppLogger.info(
      'API Request: POST ${AppUrls.batteryGraphUrl} - sn=$sn, date=$date',
    );
    AppLogger.info('Response: ${response.data}');

    if (!response.failed && response.data != null) {
      final data = response.data as Map<String, dynamic>;

      // Check for success field
      if (data['success'] == true && data['result'] != null) {
        final result = data['result'] as Map<String, dynamic>;
        final records = result['records'] as List<dynamic>?;

        if (records != null) {
          final batteryGraph = records
              .map((e) =>
                  DeviceBatteryGraphModel.fromJson(e as Map<String, dynamic>))
              .toList();
          return right(batteryGraph);
        }
      }
    }

    // Extract error message from response if available
    String errorMessage = "Failed to fetch battery graph";
    if (response.data != null && response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;
      errorMessage = data['message']?.toString() ?? response.message;
    } else if (response.message.isNotEmpty) {
      errorMessage = response.message;
    }

    return left(errorMessage);
  }

  Future<Either<String, List<DeviceBatteryGraphModel>>> getBatteryHistoricalGraph({
    required String sn,
    required String period, // 'monthly' or 'yearly'
    required String date,   // YYYY-MM or YYYY
  }) async {
    try {
      final url = '${AppUrls.batteryHistoricalGraphUrl}?sn=$sn&period=$period&date=$date';
      final response = await networkRepository.get(
        url: url,
      );

      AppLogger.info('API Request: GET $url');
      AppLogger.info('Response: ${response.data}');

      if (!response.failed && response.data != null) {
        final respData = response.data as Map<String, dynamic>;

        if ((respData['success'] == true && respData['result'] != null) ||
            (respData['status'] == 'success' && respData['data'] != null)) {
          final result = respData['result'] ?? respData['data'];
          List<dynamic>? records;
          
          if (result is Map<String, dynamic> && result.containsKey('records')) {
            records = result['records'] as List<dynamic>?;
          } else if (result is List<dynamic>) {
            records = result;
          }

          if (records != null) {
            final batteryGraph = records
                .map((e) =>
                    DeviceBatteryGraphModel.fromJson(e as Map<String, dynamic>))
                .toList();
            return right(batteryGraph);
          }
        }
      }

      String errorMessage = "Failed to fetch battery historical graph";
      if (response.data != null && response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;
        errorMessage = data['message']?.toString() ?? response.message;
      } else if (response.message.isNotEmpty) {
        errorMessage = response.message;
      }

      return left(errorMessage);
    } catch (e, stackTrace) {
      AppLogger.info('Error in getBatteryHistoricalGraph: $e');
      AppLogger.error('StackTrace: $stackTrace');
      return left('Unexpected error: $e');
    }
  }
}
