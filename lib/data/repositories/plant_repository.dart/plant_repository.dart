import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart' show AppUrls;
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/data/models/paginate/paginate.dart';
import 'package:elios_app/data/models/plant_model/plant_api_model.dart';
import 'package:elios_app/data/models/plant_model/plant_management_model.dart';
import 'package:elios_app/data/models/plant_model/plant_user_list_model.dart';
import 'package:elios_app/data/models/dashboard/dashboard_count_model.dart';
import 'package:elios_app/data/models/analytics/analytics_count_model.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/alerts_model/alert_model.dart';
import 'package:elios_app/data/models/alerts_model/alerts_summary_model.dart';
import '../../../core/widgets/spider_view/energymodel.dart';
import '../../models/plant_model/device_flow_detail.dart';
import '../../models/plant_model/plant_over_view_model.dart';

class PlantRepository {
  // Updated Plant Repository Method
  Future<Either<String, Paginate<PlantApiModel>>> getPlants({
    int page = 1,
    int pageSize = 10,
    Map<String, dynamic>? extraQuery,
    required String userId,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'pageSize': pageSize.toString(),
      'userId': userId,
      if (extraQuery != null) ...extraQuery,
    };

    final response = await networkRepository.get(
      url: AppUrls.plantList,
      extraQuery: queryParams,
    );

    if (!response.failed) {
      final paginateData = Paginate<PlantApiModel>.fromJson(
        'plants', // Key where plant array is located in response
        response.data, // Pass entire response
        PlantApiModel.fromJson,
      );

      return right(paginateData);
    }
    return left(response.message);
  }

  // Add this new method for fetching dashboard counts
  Future<Either<String, DashboardCountModel>> getDashboardCount({
    required String userId,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getDashboardCount,
    );

    if (!response.failed && response.data['status'] == 'success') {
      final data = response.data['data'] as Map<String, dynamic>;
      final counts = DashboardCountModel.fromJson(data);
      return right(counts);
    }
    return left(response.data['message'] ??
        response.message ??
        'Failed to fetch dashboard counts');
  }

  // Add method for fetching analytics count
  Future<Either<String, AnalyticsCountModel>> getAnalyticsCount() async {
    final response = await networkRepository.get(
      url: AppUrls.getAnalyticsCount,
    );

    // Print the raw response for debugging
    AppLogger.info('Analytics Response: ${response.data}');

    if (response == null || response.data == null) {
      return left('Response or response data is null');
    }

    if (response.data is! Map<String, dynamic>) {
      return left('Invalid response format: expected Map<String, dynamic>');
    }

    final responseMap = response.data as Map<String, dynamic>;
    final status = responseMap['status']?.toString().toLowerCase();
    final message = responseMap['message']?.toString() ?? 'Unknown error';

    if (status == 'success') {
      final data = responseMap['data'];

      if (data == null) {
        return left('Missing "data" field in response');
      }

      if (data is! Map<String, dynamic>) {
        return left('Invalid data format: expected Map<String, dynamic>');
      }

      final analyticsCount = AnalyticsCountModel.fromJson(data);

      // Print parsed model for debugging
      AppLogger.info('Parsed AnalyticsCount: $analyticsCount');

      return right(analyticsCount);
    }

    return left(message);
  }

// Updated getPlantAlerts in PlantRepository to support pagination like getPlants
  Future<Either<String, Paginate<AlertModel>>> getPlantAlerts({
    int page = 1,
    int pageSize = 10,
    Map<String, dynamic>? extraQuery,
    required String userId,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'pageSize': pageSize.toString(),
      'userId': userId,
      if (extraQuery != null) ...extraQuery,
    };

    final response = await networkRepository.get(
      url: AppUrls.getPlantsAlerts,
      extraQuery: queryParams,
    );

    if (!response.failed) {
      final paginateData = Paginate<AlertModel>.fromJson(
        'infoerror', // Key where alert array is located in response data['data']
        response.data['data'], // Pass data from response
        AlertModel.fromJson,
      );

      // Set totalCount from total_error_num if available
      if (response.data['data'] is Map<String, dynamic>) {
        final dataMap = response.data['data'] as Map<String, dynamic>;
        
        // Debug: Print values
        print('=== API DEBUG ===');
        print('Initial totalCount: ${paginateData.totalCount}');
        print('total_error_num: ${dataMap['total_error_num']}');
        print('totalCriticalNum: ${dataMap['totalCriticalNum']}');
        print('totalResolvedNum: ${dataMap['totalResolvedNum']}');
        print('================');
        
        paginateData.totalCount =
            dataMap['total_error_num'] ?? paginateData.totalCount;
        
        // Store totalResolvedNum for active alerts count
        paginateData.activeCount =
            dataMap['totalResolvedNum'] ?? 0;
            
        // Store totalCriticalNum for inactive alerts count  
        paginateData.inactiveCount =
            dataMap['totalCriticalNum'] ?? 0;
            
        print('Final totalCount: ${paginateData.totalCount}');
        print('Final activeCount: ${paginateData.activeCount}');
        print('Final inactiveCount: ${paginateData.inactiveCount}');
        print('==================');
      }

      return right(paginateData);
    }
    return left(response.message);
  }

  Future<Either<String, PlantUserListModel>> getPlantUserList({
    required String role,
  }) async {
    final response = await networkRepository.get(
      url: "${AppUrls.userListRole}$role",
    );
    if (!response.failed) {
      return right(PlantUserListModel.fromJson(response.data));
    }
    return left(response.message);
  }

  Future<Either<String, PlantManagementModel>> addPlant({
    required PlantManagementModel plantModel,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.addPlant,
      data: plantModel.toJson(),
    );
    if (!response.failed) {
      return right(PlantManagementModel.fromJson(response.data['data']));
    }
    return left(response.message);
  }

  Future<Either<String, PlantManagementModel>> updatePlant({
    required PlantManagementModel plantModel,
  }) async {
    final response = await networkRepository.put(
      url: AppUrls.updatePlant,
      data: plantModel.toUpdateJson(),
    );
    if (!response.failed) {
      return right(PlantManagementModel.fromJson(response.data));
    }
    return left(response.message);
  }

  Future<Either<String, PlantManagementModel>> getPlantById({
    required String id,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getPlantById,
      extraQuery: {'id': id},
    );

    if (!response.failed) {
      final result = PlantManagementModel.fromJson(response.data["data"]);
      return right(result);
    }
    return left(response.message);
  }

// abc
  Future<Either<String, EnergyNode>> getDeviceList({
    required String plantId,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getPlantFlowDiagram,
      extraQuery: {'plantId': plantId}, // Made dynamic
    );

    if (!response.failed) {
      final data = response.data["data"];

      if (data is List && data.isEmpty) {
        return right(
          EnergyNode(id: plantId, deviceType: 'PLANT', children: []),
        );
      }

      // Check if data is null
      if (data == null) {
        return left('No device data available');
      }

      // Parse normal response
      final deviceData = data as Map<String, dynamic>;
      final rootNode = EnergyNode.fromJson(deviceData);
      return right(rootNode);
    }
    return left(response.message);
  }

  Future<Either<String, DeviceFlowDetailModel>> getDeviceDetails({
    required String sn,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getDeviceDetails,
      extraQuery: {"sn": sn},
    );

    if (!response.failed && response.data['status'] == 'success') {
      final data = response.data['data'] as Map<String, dynamic>;
      final details = DeviceFlowDetailModel.fromJson(data);
      return right(details);
    }
    return left(response.data['message'] ?? 'Failed to fetch device details');
  }

// Add this method to your PlantRepository class:
  Future<Either<String, bool>> deletePlant({
    required String autoId,
    required String memberId,
  }) async {
    final response = await networkRepository.delete(
      url: "${AppUrls.deletePlant}?AutoId=$autoId&CustomerEmail=$memberId",
    );

    if (!response.failed && response.data['status'] == 'success') {
      return right(true);
    }
    return left(response.data['message'] ??
        response.message ??
        'Failed to delete plant');
  }

  Future<Either<String, PlantOverViewModel>> getPlantOverView({
    required String plantId,
  }) async {
    final response = await networkRepository
        .get(url: AppUrls.getPlantOverView, extraQuery: {'plantId': plantId});

    if (!response.failed && response.data['status'] == 'success') {
      final data = response.data['data'] as Map<String, dynamic>;
      final results = PlantOverViewModel.fromJson(data);
      return right(results);
    }
    return left(response.data['message'] ??
        response.message ??
        'Failed to fetch plant overview');
  }

  // Add method for fetching alerts summary
  Future<Either<String, AlertsSummaryModel>> getAlertsSummary({
    String period = 'daily',
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getAlertsSummary,
      extraQuery: {'period': period},
    );

    if (!response.failed && response.data['status'] == 'success') {
      final data = response.data['data'] as Map<String, dynamic>;
      final summary = AlertsSummaryModel.fromJson(data);
      return right(summary);
    }
    return left(response.data['message'] ??
        response.message ??
        'Failed to fetch alerts summary');
  }
}
