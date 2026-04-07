import 'dart:developer' as developer;
import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/device_model/device_list_model.dart';
import 'package:elios_app/data/models/device_model/device_view_model.dart';
import 'package:elios_app/data/models/device_model/device_overview_model.dart';
import 'package:elios_app/data/models/device_model/device_chart_model.dart';
import 'package:elios_app/data/models/device_model/device_flow_model.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_detail_model.dart';

class DeviceRepository {
  DeviceRepository();

  // Get device detail by GoodsID
  Future<Either<String, DeviceDetailModel>> getDeviceDetailByGoodsId({
    required String sn,
    String? email,
  }) async {
    final trimmedSn = sn.trim();
    developer.log('getDeviceDetailByGoodsId called with sn: $trimmedSn and email: $email',
        name: 'DeviceRepository');

    final response = await networkRepository.get(
      url: AppUrls.getDeviceByGoodsID,
      extraQuery: {
        "sn": trimmedSn,
        if (email != null && email.isNotEmpty) "email": email,
      },
    );

    developer.log(
        'API Response - failed: ${response.failed}, message: ${response.message}',
        name: 'DeviceRepository');

    if (!response.failed && response.data != null) {
      try {
        final Map<String, dynamic> responseMap = 
            response.data is Map<String, dynamic> ? response.data : {};

        // Explicitly check for error status even with HTTP 200
        if (responseMap.containsKey('status') && responseMap['status'] != 'success') {
          final errorMsg = responseMap['message']?.toString() ?? 'Failed to fetch device details (Status Error)';
          developer.log('API returned error status: $errorMsg', name: 'DeviceRepository');
          return left(errorMsg);
        }

        Map<String, dynamic>? dataJson;
        // Check if data is nested under "data" key
        if (responseMap.containsKey('data')) {
          dataJson = responseMap['data'] as Map<String, dynamic>?;
        } else {
          // If no "data" key and status is not error, use the entire response
          dataJson = responseMap;
        }

        if (dataJson != null && dataJson.isNotEmpty) {
          final deviceDetailModel = DeviceDetailModel.fromJson(dataJson);
          developer.log(
              'DeviceDetailModel parsed successfully: ${deviceDetailModel.deviceName}',
              name: 'DeviceRepository');
          return right(deviceDetailModel);
        } else {
          developer.log('dataJson is null or empty',
              name: 'DeviceRepository');
          return left('No device data found in response');
        }
      } catch (e, stackTrace) {
        developer.log('Error parsing DeviceDetailModel: $e',
            name: 'DeviceRepository');
        developer.log('StackTrace: $stackTrace', name: 'DeviceRepository');
        return left('Error parsing device data: $e');
      }
    }

    final errorMessage = response.message.isNotEmpty
        ? response.message
        : 'Failed to fetch device details';
    developer.log('Returning error: $errorMessage', name: 'DeviceRepository');
    return left(errorMessage);
  }

  // Get device flow diagram
  Future<Either<String, DeviceFlowModel>> getDeviceFlowDiagram({
    required String sn,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getDeviceFlowDiagram,
      extraQuery: {"sn": sn},
    );

    if (!response.failed && response.data['status'] == 'success') {
      final flowData = DeviceFlowModel.fromJson(response.data['data']);
      return right(flowData);
    }
    return left(response.data['message'] ??
        response.message ??
        'Failed to fetch flow diagram');
  }

  // get device list of dashboard
  Future<Either<String, (int, int, int, int, int, int, List<Device>)>>
      getDeviceListByType({
    String? status, // 'ONLINE', 'OFFLINE', 'FAULT', null for no filter
    int page = 1,
    int pageSize = 10,
    Map<String, dynamic>? extraQuery,
    String? userId,
    String? type, // Updated to accept device type
  }) async {
    final queryParams = {
      'page': page.toString(),
      'pageSize': pageSize.toString(),
      if (userId != null && userId.isNotEmpty) 'userId': userId,
      // Backend expects 'type' (e.g., INVERTER | BATTERY)
      if (type != null) 'deviceType': type,
      if (status != null) 'status': status,
      if (extraQuery != null) ...extraQuery,
    };

    final response = await networkRepository.get(
      url: AppUrls.deviceList,
      extraQuery: queryParams,
    );

    developer.log(
        'DeviceRepository.getDeviceListByType: response.failed=${response.failed}',
        name: 'DeviceRepository');
    developer.log(
        'DeviceRepository.getDeviceListByType: response.data=${response.data}',
        name: 'DeviceRepository');

    if (!response.failed) {
      try {
        // Handle different response structures
        Map<String, dynamic> dataMap;
        if (response.data is Map<String, dynamic> &&
            response.data.containsKey("data")) {
          dataMap = response.data["data"] as Map<String, dynamic>;
        } else if (response.data is Map<String, dynamic>) {
          dataMap = response.data as Map<String, dynamic>;
        } else {
          return left('Invalid response format: ${response.data.runtimeType}');
        }

        final devicesList = dataMap["devices"] as List<dynamic>? ?? [];

        // Parse devices with error handling
        final List<Device> devices = [];
        for (var item in devicesList) {
          try {
            if (item is Map<String, dynamic>) {
              devices.add(Device.fromJson(item));
            }
          } catch (e) {
            print('Error parsing device: $e, item: $item');
            // Continue parsing other devices
          }
        }

        final totalPages = (dataMap["totalPages"] as num?)?.toInt() ?? 0;
        final recordsCount = (dataMap["recordsCount"] as num?)?.toInt() ??
            (dataMap["totalCount"] as num?)?.toInt() ??
            (dataMap["total"] as num?)?.toInt() ??
            (totalPages * 10); // Fallback: estimate from totalPages
        final onlineCount = (dataMap["online"] as num?)?.toInt() ?? 0;
        final offlineCount = (dataMap["offline"] as num?)?.toInt() ?? 0;
        final faultCount = (dataMap["fault"] as num?)?.toInt() ?? 0;

        print(
            'DeviceRepository: Parsed ${devices.length} devices, totalPages: $totalPages, recordsCount: $recordsCount');

        return right((
          totalPages,
          recordsCount,
          onlineCount,
          offlineCount,
          faultCount,
          devices.length,
          devices
        ));
      } catch (e, stackTrace) {
        print('Error parsing device list response: $e');
        print('Stack trace: $stackTrace');
        print('Response data: ${response.data}');
        return left('Error parsing response: $e');
      }
    }
    return left(response.message);
  }

  // get device list of plant (unchanged)
  Future<Either<String, List<DeviceViewModel>>> getDeviceListOfPlant({
    required String plantId,
    required String email,
    required String type,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getDeviceListOfPlant,
      extraQuery: {"AutoID": plantId, "email": email, "type": type},
    );

    if (!response.failed) {
      final Map<String, dynamic> responseBody = response.data;
      final List<dynamic> dataList = responseBody['data'] ?? [];
      final List<DeviceViewModel> devices = dataList
          .map((json) => DeviceViewModel.fromJson(json as Map<String, dynamic>))
          .toList();
      return right(devices);
    }
    return left(response.message);
  }

// Add this method to your DeviceRepository class:
  Future<Either<String, bool>> deleteDevice({
    required String sn,
  }) async {
    final response = await networkRepository.delete(
      url: "${AppUrls.deleteDevice}?sn=$sn",
    );

    if (!response.failed && response.data['status'] == 'success') {
      return right(true);
    }
    return left(response.data['message'] ??
        response.message ??
        'Failed to delete device');
  }

  // Get device overview data
  Future<Either<String, DeviceOverviewModel>> getDeviceOverview({
    String? userId,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.deviceOverview,
      extraQuery: {
        if (userId != null && userId.isNotEmpty) 'userId': userId,
      },
    );

    if (!response.failed && response.data['status'] == 'success') {
      final overview = DeviceOverviewModel.fromJson(response.data['data']);
      return right(overview);
    }
    return left(response.data['message'] ??
        response.message ??
        'Failed to fetch device overview');
  }

  // Get device monthly chart data
  Future<Either<String, DeviceChartModel>> getDeviceMonthlyChart({
    String? userId,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.deviceMonthlyGraph,
      extraQuery: {
        if (userId != null && userId.isNotEmpty) 'userId': userId,
      },
    );

    if (!response.failed && response.data['status'] == 'success') {
      final chartData = DeviceChartModel.fromJson(response.data['data']);
      return right(chartData);
    }
    return left(response.data['message'] ??
        response.message ??
        'Failed to fetch device chart data');
  }

  // // Get device detail by GoodsID
  // Future<Either<String, DeviceDetailModel>> getDeviceDetailByGoodsId({
  //   required String goodsId,
  // }) async {
  //   final response = await networkRepository.get(
  //     url: AppUrls.getDeviceByGoodsID,
  //     extraQuery: {"sn": goodsId},
  //   );

  //   if (!response.failed) {
  //     final dataJson = response.data["data"] as Map<String, dynamic>? ?? response.data;
  //     final deviceDetailModel = DeviceDetailModel.fromJson(dataJson);
  //     return right(deviceDetailModel);
  //   }
  //   return left(response.message);
  // }

  // // Get device log info (errors/logs)
  // Future<Either<String, List<AlertModel>>> getDeviceLogInfo({
  //   required String goodsId,
  //   required String memberId,
  //   required String selectType,
  //   required String sign,
  //   String? sDate,
  //   String? eDate,
  // }) async {
  //   final data = {
  //     "GoodsID": goodsId,
  //     "MemberID": memberId,
  //     "selectType": selectType,
  //     "Sign": sign,
  //     if (sDate != null) "SDate": sDate,
  //     if (eDate != null) "EDate": eDate,
  //   };

  //   final response = await networkRepository.post(
  //     url: AppUrls.getAlertPlantUrl,
  //     data: data,
  //     useFormUrlEncoded: true,
  //     baseUrl: thirdPartyBaseUrl,
  //   );

  //   if (!response.failed) {
  //     final Map<String, dynamic> responseBody = response.data;
  //     final List<dynamic> dataList = responseBody['infoerror'] ?? [];
  //     final List<AlertModel> logs = dataList
  //         .map((json) => AlertModel.fromJson(json as Map<String, dynamic>))
  //         .toList();
  //     return right(logs);
  //   }
  //   return left(response.message);
  // }
}
