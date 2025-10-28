
class DashboardCountModel {
  final int userCount;
  final double totalCapacity;
  final int totalDevice;
  final int totalPlant;

  DashboardCountModel({
    required this.userCount,
    required this.totalCapacity,
    required this.totalDevice,
    required this.totalPlant,
  });

  factory DashboardCountModel.fromJson(Map<String, dynamic> json) {
    return DashboardCountModel(
      userCount: json['usersCount'] ?? 0,
      totalCapacity: (json['totalCapacity'] ?? 0).toDouble(),
      totalDevice: json['totalDevice'] ?? 0,
      totalPlant: json['totalPlant'] ?? 0,
    );
  }
}