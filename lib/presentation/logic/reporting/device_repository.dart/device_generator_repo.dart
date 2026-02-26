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

  // Inside DeviceGeneratorRepository class
  Future<Either<String, bool>> updateGeneratorStatus({
    required String goodsId,
    required String email,
    required int mode,
  }) async {
    final response = await networkRepository.post(
      url: '${AppUrls.getDeviceGenerator}/$goodsId/$email/control',
      data: {
        "mode": mode,
      },
    );

    if (!response.failed) {
      return right(true);
    }
    return left(response.message);
    // try {
    //   final response = await dio.post(
    //     '/your-update-endpoint-here', // Replace with actual endpoint
    //     data: {
    //       "mode": mode,
    //     },
    //     queryParameters: {
    //       'goodsId': goodsId,
    //       'email': email,
    //     },
    //   );

    //   if (response.statusCode == 200 || response.statusCode == 201) {
    //     return right(true);
    //   } else {
    //     return left('Failed to update generator mode');
    //   }
    // } catch (e) {
    //   return left(e.toString());
    // }
  }
}
