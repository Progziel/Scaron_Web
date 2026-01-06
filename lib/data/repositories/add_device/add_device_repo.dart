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
    String? dsn,
  }) async {
    final data = {
      'plantId': plantId,
      'sn': sn,
      'deviceType': deviceType,
    };
    
    // Only add DSN if provided (for INVERTER device type)
    if (dsn != null && dsn.isNotEmpty) {
      data['dsn'] = dsn;
    }
    
    final response = await networkRepository.post(
      url: AppUrls.addDevice, 
      data: data,
    );

    // Check both HTTP status code (200/201) and status field in response data
    if (!response.failed && response.data != null) {
      // Check status field in response data
      final responseData = response.data;
      final status = responseData is Map ? responseData['status'] : null;
      final statusCode = responseData is Map ? responseData['statusCode'] : null;
      
      AppLogger.info('Add Device Response - HTTP Status Code: 200, Response Status Code: $statusCode, Status: $status');
      AppLogger.info('Add Device Response Data: $responseData');
      
      // Check if status field is "failed" or "failure"
      final isStatusFailed = status == 'failed' || status == 'failure' || status == false;
      
      // If HTTP status code is 200 but status field is "failed", treat as error
      if (isStatusFailed) {
        String errorMessage = 'Device addition failed';
        if (responseData is Map && responseData['message'] != null) {
          errorMessage = responseData['message'].toString();
        } else if (response.message.isNotEmpty) {
          errorMessage = response.message;
        }
        AppLogger.error('Add Device Failed - HTTP Status: 200, but Response Status: $status, Message: $errorMessage');
        return left(errorMessage);
      }
      
      // Both HTTP status code is 200 and status field is not "failed" - success
      AppLogger.success('Add Device Success - Status: $status');
      return right(DeviceViewModel.fromJson(responseData['data']));
    }
    
    // Handle case where response.failed is true (HTTP status code is not 200/201)
    AppLogger.error('Add Device Failed - HTTP Status not 200/201: ${response.message}');
    return left(response.message);
  }

}