import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:elios_app/core/constants/app_constants.dart';

import '../../../../core/constants/app_urls.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../initializer.dart';
import '../../../models/alerts_model/alert_model.dart';

class PlantAlertRepository {

  Future<Either<String, List<AlertModel>>> getAlertPlant({
    required String memberId,
    required String autoGroupId,
    required String selectType,
 
  }) async {
    try {
      final response = await networkRepository.post(
        url: AppUrls.getAlertPlantUrl,
        baseUrl: baseUrl,
        isThirdParty: true,
        useFormUrlEncoded: true,
        data: {
          "MemberID": memberId,
          "GoodsID": autoGroupId,
          "selectType": selectType,
      
        },
      );

      AppLogger.info(
        'API Request: $thirdPartyBaseUrl${AppUrls.getAlertPlantUrl}',
      );
      AppLogger.error('Response: ${response.data}');

      if (!response.failed && response.data is Map<String, dynamic>) {
        final Map<String, dynamic> data = response.data;
        if (data.containsKey('infoerror') &&
            data['infoerror'] is List<dynamic>) {
          final alerts = (data['infoerror'] as List<dynamic>)
              .map((e) => AlertModel.fromJson(e as Map<String, dynamic>))
              .toList();
          return right(alerts);
        }
      }

      return left(
        response.message.isNotEmpty
            ? response.message
            : "Failed to fetch plant alerts",
      );
    } catch (e, stackTrace) {
      AppLogger.info('Error in getAlertPlant: $e');
      AppLogger.error('StackTrace: $stackTrace');
      return left('Unexpected error: $e');
    }
  }
}