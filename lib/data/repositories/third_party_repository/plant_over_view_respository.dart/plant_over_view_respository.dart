import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_constants.dart';

import '../../../../core/constants/app_urls.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../initializer.dart';
import '../../../models/plant_model/plant_over_view_graph_model.dart';

class PlantOverViewRepository {
  //signature method

  // Future<Either<String, String>> signatureLogin({required String email }) async {
  //   final response = await networkRepository.post(
  //     url: AppUrls.signatureUrl,
  //     baseUrl: thirdPartyBaseUrl,
  //     isThirdParty: true,
  //     useFormUrlEncoded: true,
  //     // data: {"progziel01": "email", "Password": '123456'},
  //     data: {"MemberID": 'progziel01', "Password": 'Solar123456'},
  //   );
  //   if (!response.failed && response.data is String) {
  //     return right(response.data as String);
  //   }
  //   return left(
  //     response.message.isNotEmpty ? response.message : "Signature failed",
  //   );
  // }

  // get plantoverview graph
  Future<Either<String, List<PlantOverviewGraphModel>>> plantOverviewGraph({
    required String memberId,
    required String autoGroupId,
    required String type,
    required String date,
    required String sign,
  }) async {
    try {
      final response = await networkRepository.post(
        url: AppUrls.plantOverViewGraphUrl,
        baseUrl: thirdPartyBaseUrl,
        isThirdParty: true,
        useFormUrlEncoded: true,
        data: {
          "MemberID": memberId,
          "GroupAutoID": autoGroupId,
          "Type": type,
          "date": date,
          "Sign": sign,
        },
      );

      AppLogger.info(
        'API Request: $thirdPartyBaseUrl${AppUrls.plantOverViewGraphUrl}',
      );

      AppLogger.error('Response: ${response.data}');

      if (!response.failed && response.data is List<dynamic>) {
        final plantOverviews = (response.data as List<dynamic>)
            .map(
              (e) =>
                  PlantOverviewGraphModel.fromJson(e as Map<String, dynamic>),
            )
            .toList();
        return right(plantOverviews);
      }

      return left(
        response.message.isNotEmpty
            ? response.message
            : "Failed to fetch plant overview",
      );
    } catch (e, stackTrace) {
      AppLogger.info('Error in plantOverviewGraph: $e');
      AppLogger.error('StackTrace: $stackTrace');
      return left('Unexpected error: $e');
    }
  }


}