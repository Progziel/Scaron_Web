import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/data/models/device_model/device_view_model.dart';
import 'package:elios_app/initializer.dart';

class AddDeviceRepo {
  Future<Either<String, DeviceViewModel>> addDevice({
    required String plantId,
    required String sn,
    required String deviceType,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.addDevice, // Assume AppUrls has addDevice = '/lo/addDevice'
      data: {
        'plantId': plantId,
        'sn': sn,
        'deviceType': deviceType,
      },
    );

    if (!response.failed) {
      AppLogger.success('Add Device Response: ${response.data}');
     return right(DeviceViewModel.fromJson(response.data['data']));
      // return right(true);
    }
    AppLogger.error('Add Device Failed: ${response.message}');
    return left(response.message);
  }

}