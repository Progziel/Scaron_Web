
class DashboardCountModel {
  final int userCount;
  final double totalCapacity;
  final int totalDevice;
  final int totalPlant;
  final int subAdminCount;
  final int distributorCount;
  final int installerCount;
  final int customerCount;

  DashboardCountModel({
    required this.userCount,
    required this.totalCapacity,
    required this.totalDevice,
    required this.totalPlant,
    required this.subAdminCount,
    required this.distributorCount,
    required this.installerCount,
    required this.customerCount,
  });

  factory DashboardCountModel.fromJson(Map<String, dynamic> json) {
    return DashboardCountModel(
      userCount: json['usersCount'] ?? 0,
      totalCapacity: (json['totalCapacity'] ?? 0).toDouble(),
      totalDevice: json['totalDevice'] ?? 0,
      totalPlant: json['totalPlant'] ?? 0,
      subAdminCount: json['subAdminCount'] ?? 0,
      distributorCount: json['distributorCount'] ?? 0,
      installerCount: json['installerCount'] ?? 0,
      customerCount: json['customerCount'] ?? 0,
    );
  }
}