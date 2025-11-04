import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_constants.dart';

import '../../../../core/constants/app_urls.dart';
import '../../../../core/utils/app_logger_util.dart';

import '../../../../initializer.dart';
import '../../../models/device_model/device_graph_model.dart';

class DeviceThirdRepository {
  Future<Either<String, List<DeviceGraphModel>>> getDeviceGraph({
    required String memberId,
    required String goodsId,
    required String type,
    required String date,

  }) async {
    try {
      final response = await networkRepository.post(
        url: AppUrls.deviceGraphUrl,
        baseUrl: baseUrl,
        isThirdParty: true,
        useFormUrlEncoded: true,
        data: {
          "MemberID": memberId,
          "GoodsID": goodsId,
          "Type": type,
          "date": date,
     
        },
      );

      AppLogger.info(
        'API Request: $baseUrl${AppUrls.plantOverViewGraphUrl}',
      );

      AppLogger.error('Response: ${response.data}');

      if (!response.failed && response.data is List<dynamic>) {
        final deviceGraph = (response.data as List<dynamic>)
            .map((e) => DeviceGraphModel.fromJson(e as Map<String, dynamic>))
            .toList();
        return right(deviceGraph);
      }

      return left(
        response.message.isNotEmpty
            ? response.message
            : "Failed to fetch device graph",
      );
    } catch (e, stackTrace) {
      AppLogger.info('Error in device graph: $e');
      AppLogger.error('StackTrace: $stackTrace');
      return left('Unexpected error: $e');
    }
  }

 
}
