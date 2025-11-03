// lib/data/repositories/plant_repository.dart (Updated getPlantAlerts to accept extraQuery)
import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart' show AppUrls;
import 'package:elios_app/data/models/paginate/paginate.dart';
import 'package:elios_app/data/models/plant_model/plant_api_model.dart';
import 'package:elios_app/data/models/plant_model/plant_management_model.dart';
import 'package:elios_app/data/models/plant_model/plant_user_list_model.dart';
import 'package:elios_app/data/models/dashboard/dashboard_count_model.dart';
import 'package:elios_app/data/models/analytics/analytics_count_model.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/data/models/alerts_model/alert_model.dart';

import '../../../core/widgets/spider_view/energymodel.dart';
import '../../models/plant_model/device_flow_detail.dart';
import '../../models/plant_model/plant_over_view_model.dart';

class PlantRepository {
  // Updated Plant Repository Method
  Future<Either<String, Paginate<PlantApiModel>>> getPlants({
    int page = 1,
    Map<String, dynamic>? extraQuery,
    required String userId,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'pageSize': '10',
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
  Future<Either<String, AnalyticsCountModel>> getAnalyticsCount({
    required String userId,
  }) async {
    try {
      final response = await networkRepository.get(
        url: AppUrls.getAnalyticsCount,
        extraQuery: {'userId': userId},
      );

      print('Analytics Count API Response: ${response.data}');
      print('Analytics Count API Failed: ${response.failed}');
      print('Analytics Count API Message: ${response.message}');
      
      if (response.data == null) {
        print('ERROR: Response data is null');
        return left('Response data is null');
      }
      
      if (response.data is! Map) {
        print('ERROR: Response data is not a Map: ${response.data.runtimeType}');
        return left('Invalid response format');
      }
      
      final Map<String, dynamic> responseMap = response.data as Map<String, dynamic>;
      
      if (!response.failed && responseMap['status'] == 'success') {
        if (responseMap['data'] == null) {
          print('ERROR: Response data[\'data\'] is null');
          return left('Data field is missing in response');
        }
        
        final data = responseMap['data'] as Map<String, dynamic>;
        print('Analytics Count Data: $data');
        
        final analyticsCount = AnalyticsCountModel.fromJson(data);
        print('Parsed Analytics Count: currentPower=${analyticsCount.currentPower}, totalGeneration=${analyticsCount.totalGeneration}, todayGeneration=${analyticsCount.todayGeneration}, totalKwp=${analyticsCount.totalKwp}');
        return right(analyticsCount);
      }
      
      print('Analytics Count API Failed - Status: ${responseMap['status']}');
      return left(
        responseMap['message']?.toString() ?? 'Failed to fetch analytics count'
      );
    } catch (e, stackTrace) {
      print('ERROR in getAnalyticsCount: $e');
      print('StackTrace: $stackTrace');
      return left('Exception: $e');
    }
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
        paginateData.totalCount =
            dataMap['total_error_num'] ?? paginateData.totalCount;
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

  Future<Either<String, EnergyNode>> getDeviceList({
    required String plantId,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getPlantFlowDiagram,
      extraQuery: {
        'plantId':plantId
      }, // Made dynamic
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
    final response = await networkRepository.get(
      url: AppUrls.getPlantOverView,
      extraQuery: {
        'plantId': plantId
      }
    );

    if (!response.failed && response.data['status'] == 'success') {
      final data = response.data['data'] as Map<String, dynamic>;
      final results = PlantOverViewModel.fromJson(data);
      return right(results);
    }
    return left(response.data['message'] ??
        response.message ??
        'Failed to fetch plant overview');
  }

}
