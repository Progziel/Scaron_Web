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
    final trimmedGoodsId = goodsId.trim();
    final trimmedEmail = email.trim();
    final response = await networkRepository.get(
      url: '${AppUrls.getDeviceGenerator}/$trimmedGoodsId/$trimmedEmail/status',
    );

    if (!response.failed && response.data != null) {
      final responseMap = response.data as Map<String, dynamic>;

      // Check for status failure
      if (responseMap.containsKey('status') &&
          responseMap['status'] != 'success') {
        return left(responseMap['message']?.toString() ??
            'Failed to fetch generator details');
      }

      final dataJson =
          responseMap["data"] as Map<String, dynamic>? ?? responseMap;
      final deviceGeneratorModel = DeviceGeneratorModel.fromJson(dataJson);
      return right(deviceGeneratorModel);
    }
    return left(response.message.isNotEmpty
        ? response.message
        : 'Failed to fetch generator details');
  }

  // Inside DeviceGeneratorRepository class
  Future<Either<String, bool>> updateGeneratorStatus({
    required String goodsId,
    required String email,
    required int mode,
  }) async {
    final trimmedGoodsId = goodsId.trim();
    final trimmedEmail = email.trim();
    final response = await networkRepository.post(
      url: '${AppUrls.getDeviceGenerator}/$trimmedGoodsId/$trimmedEmail/control',
      data: {
        "mode": mode,
      },
    );

    if (!response.failed && response.data != null) {
      final responseMap = response.data as Map<String, dynamic>;
      if (responseMap.containsKey('status') &&
          responseMap['status'] != 'success') {
        return left(responseMap['message']?.toString() ??
            'Failed to update generator status');
      }
      return right(true);
    }
    return left(response.message.isNotEmpty
        ? response.message
        : 'Failed to update generator status');
  }
}
