class PlantOverviewGraphModel {
  final String? type;
  final List<PlantOverviewGraphDate>? date;

  PlantOverviewGraphModel({this.type, this.date});

  factory PlantOverviewGraphModel.fromJson(Map<String, dynamic> json) {
    return PlantOverviewGraphModel(
      type: json['type'] as String?,
      date: (json['date'] as List<dynamic>?)
          ?.map((e) => PlantOverviewGraphDate.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'type': type,
        'date': date?.map((e) => e.toJson()).toList(),
      };
}

class PlantOverviewGraphDate {
  final String? inDate;
  final num? pac;

  PlantOverviewGraphDate({this.inDate, this.pac});

  factory PlantOverviewGraphDate.fromJson(Map<String, dynamic> json) {
    return PlantOverviewGraphDate(
      inDate: json['inDate'] as String?,
      pac: json['pac'] as num?,
    );
  }

  Map<String, dynamic> toJson() => {
        'inDate': inDate,
        'pac': pac,
      };
}