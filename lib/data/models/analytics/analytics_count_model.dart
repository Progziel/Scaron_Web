class AnalyticsCountModel {
  final String currentPower;
  final String totalGeneration;
  final String todayGeneration;
  final String totalKwp;

  AnalyticsCountModel({
    required this.currentPower,
    required this.totalGeneration,
    required this.todayGeneration,
    required this.totalKwp,
  });

  factory AnalyticsCountModel.fromJson(Map<String, dynamic> json) {
    final currentPower = json['currentPower'] ?? '';
    final totalGeneration = json['totalGeneration'] ?? '';
    final todayGeneration = json['todayGeneration'] ?? '';
    final totalKwp = json['totalKwp'] ?? '';

    return AnalyticsCountModel(
      currentPower: currentPower,
      totalGeneration: totalGeneration,
      todayGeneration: todayGeneration,
      totalKwp: totalKwp,
    );
  }
}
