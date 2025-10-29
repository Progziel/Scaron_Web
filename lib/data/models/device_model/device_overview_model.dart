class DeviceOverviewModel {
  final int totalDevices;
  final int totalInverters;
  final int totalBatteries;

  DeviceOverviewModel({
    required this.totalDevices,
    required this.totalInverters,
    required this.totalBatteries,
  });

  factory DeviceOverviewModel.fromJson(Map<String, dynamic> json) {
    return DeviceOverviewModel(
      totalDevices: json['totalDevices'] ?? 0,
      totalInverters: json['totalInverters'] ?? 0,
      totalBatteries: json['totalBatteries'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalDevices': totalDevices,
      'totalInverters': totalInverters,
      'totalBatteries': totalBatteries,
    };
  }
}
