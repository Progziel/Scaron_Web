// plant_over_view_graph_model.dart
import '../../../core/utils/app_logger_util.dart';

class PlantOverviewGraphModel {
  final String? type;
  final List<PlantOverviewGraphDate>? date;

  PlantOverviewGraphModel({this.type, this.date});

  factory PlantOverviewGraphModel.fromJson(Map<String, dynamic> json) {
     AppLogger.info("Parsing JSON: $json"); // SEE WHAT'S COMING

    final type = json['type'] as String?;
    final dateList = (json['date'] as List<dynamic>?)
        ?.map((e) {
          final item = e as Map<String, dynamic>;
          final date = PlantOverviewGraphDate.fromJson(item);
           AppLogger.info("  → Date: ${date.inDate}, Value: ${date.pac}");
          return date;
        })
        .toList();

    final model = PlantOverviewGraphModel(type: type, date: dateList);
     AppLogger.info("Created Model → Type: $type, Points: ${dateList?.length ?? 0}");
    return model;
  }
}

class PlantOverviewGraphDate {
  final String? inDate;
  final num? pac;

  PlantOverviewGraphDate({this.inDate, this.pac});

  factory PlantOverviewGraphDate.fromJson(Map<String, dynamic> json) {
    final inDate = json['inDate'] as String? ?? json['inTime'] as String?;
    final pac = json['pac'] ?? json['Production'] ?? json['grid'] ?? json['load'] ?? 0;

    return PlantOverviewGraphDate(inDate: inDate, pac: pac);
  }
}