import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/initializer.dart';

import '../../listing/device_management/device_generator_model.dart';

class DeviceGeneratorRepository {
  DeviceGeneratorRepository();

  Future<Either<String, DeviceGeneratorModel>> getDeviceGenerator({
    required String goodsId,
    required String email,
  }) async {
    final response = await networkRepository.get(
      url: '${AppUrls.getDeviceGenerator}/$goodsId/$email/status',
    );

    if (!response.failed) {
      final dataJson =
          response.data["data"] as Map<String, dynamic>? ?? response.data;
      final deviceGeneratorModel = DeviceGeneratorModel.fromJson(dataJson);
      return right(deviceGeneratorModel);
    }
    return left(response.message);
  }
}
