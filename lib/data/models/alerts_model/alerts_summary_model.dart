class AlertsSummaryModel {
  final int battery;
  final int inverter;
  final int total;

  AlertsSummaryModel({
    required this.battery,
    required this.inverter,
    required this.total,
  });

  factory AlertsSummaryModel.fromJson(Map<String, dynamic> json) {
    return AlertsSummaryModel(
      battery: (json['BATTERY'] as num?)?.toInt() ?? 0,
      inverter: (json['INVERTER'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'BATTERY': battery,
      'INVERTER': inverter,
      'total': total,
    };
  }
}

