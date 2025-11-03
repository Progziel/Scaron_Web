// plant_over_view_respository.dart
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:elios_app/core/constants/app_constants.dart';
import '../../../../core/constants/app_urls.dart';

import '../../../../initializer.dart';
import '../../../models/plant_model/plant_over_view_graph_model.dart';

class PlantOverViewRepository {
  Future<Either<String, List<PlantOverviewGraphModel>>> plantOverviewGraph({
    required String memberId,
    required String autoGroupId,
    required String type,
    required String date,
  }) async {
    try {
      final response = await networkRepository.post(
        url: AppUrls.plantOverViewGraphUrl,
        baseUrl: baseUrl, // ← FIXED: was 'baseUrl'
        isThirdParty: true,
        useFormUrlEncoded: true,
        data: {
          "MemberID": memberId,
          "GroupAutoID": autoGroupId,
          "Type": type,
          "date": date,
        },
      );



      if (response.failed) {

        return left(response.message);
      }

      final raw = response.data;
      if (raw is! List) {
  
        return left("Invalid response format");
      }

      if (raw.isEmpty) {
    
        return right([]);
      }

      final List<PlantOverviewGraphModel> result = [];

      // CASE 1: DAY FORMAT → [{ "inTime": "00:00", "Production": 0, ... }]
      if (raw[0] is Map && raw[0].containsKey('inTime')) {
     

        final grouped = {
          'EPDay': <PlantOverviewGraphDate>[],
          'ETDay': <PlantOverviewGraphDate>[],
          'EFDay': <PlantOverviewGraphDate>[],
        };

        for (var item in raw) {
          final map = item as Map<String, dynamic>;
          final inTime = map['inTime'] as String?;
          if (inTime == null) continue;

          final fullTime = '$date $inTime';
          final prod = (map['Production'] ?? 0).toDouble();
          final grid = (map['grid'] ?? 0).toDouble();
          final load = (map['load'] ?? 0).toDouble();

        

          grouped['EPDay']!.add(PlantOverviewGraphDate(inDate: fullTime, pac: prod));
          grouped['ETDay']!.add(PlantOverviewGraphDate(inDate: fullTime, pac: grid));
          grouped['EFDay']!.add(PlantOverviewGraphDate(inDate: fullTime, pac: load));
        }

        grouped.forEach((type, dates) {
          result.add(PlantOverviewGraphModel(type: type, date: dates));
     
        });

        return right(result);
      }

      // CASE 2: MONTH/YEAR → [{ "type": "EPMonth", "date": [...] }]
      if (raw[0] is Map && raw[0].containsKey('type')) {
       

        for (var json in raw) {
          final model = PlantOverviewGraphModel.fromJson(json as Map<String, dynamic>);
          result.add(model);
      
        }

        return right(result);
      }


      return left("Unknown data format");

    } on DioException catch (dioError) {

      return left("Network error: ${dioError.message ?? "Unknown"}");

    } catch (e, s) {
   
      return left("App crash: $e");
    }
  }


  
}