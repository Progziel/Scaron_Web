import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';

import 'package:elios_app/initializer.dart';

import '../../models/firm_ware_model.dart/firm_ware_model.dart';

class FirmWareRepository {
  Future<Either<String, FirmWareModel>> uploadFirmware({
    required FirmWareModel firmWareModel,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.uploadFirmWare,
      data: firmWareModel.toJson(),
    );

    if (!response.failed) {
      return right(FirmWareModel.fromJson(response.data['data']));
      // return right(true);
    }
    AppLogger.error('Add firmware Failed: ${response.message}');
    return left(response.message);
  }
}
