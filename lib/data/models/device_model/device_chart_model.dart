class DeviceChartData {
  final String month;
  final int inverters;
  final int batteries;
  final int total;

  DeviceChartData({
    required this.month,
    required this.inverters,
    required this.batteries,
    required this.total,
  });

  factory DeviceChartData.fromJson(Map<String, dynamic> json) {
    return DeviceChartData(
      month: json['month']?.toString() ?? '',
      inverters: json['inverters'] ?? 0,
      batteries: json['batteries'] ?? 0,
      total: json['total'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'month': month,
      'inverters': inverters,
      'batteries': batteries,
      'total': total,
    };
  }
}

class DeviceChartSummary {
  final int totalInverters;
  final int totalBatteries;
  final int totalDevices;

  DeviceChartSummary({
    required this.totalInverters,
    required this.totalBatteries,
    required this.totalDevices,
  });

  factory DeviceChartSummary.fromJson(Map<String, dynamic> json) {
    return DeviceChartSummary(
      totalInverters: json['totalInverters'] ?? 0,
      totalBatteries: json['totalBatteries'] ?? 0,
      totalDevices: json['totalDevices'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalInverters': totalInverters,
      'totalBatteries': totalBatteries,
      'totalDevices': totalDevices,
    };
  }
}

class DeviceChartModel {
  final int year;
  final List<DeviceChartData> chartData;
  final DeviceChartSummary summary;

  DeviceChartModel({
    required this.year,
    required this.chartData,
    required this.summary,
  });

  factory DeviceChartModel.fromJson(Map<String, dynamic> json) {
    return DeviceChartModel(
      year: json['year'] ?? 2025,
      chartData: (json['chartData'] as List<dynamic>?)
              ?.map((item) =>
                  DeviceChartData.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      summary: DeviceChartSummary.fromJson(json['summary'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'year': year,
      'chartData': chartData.map((item) => item.toJson()).toList(),
      'summary': summary.toJson(),
    };
  }
}
