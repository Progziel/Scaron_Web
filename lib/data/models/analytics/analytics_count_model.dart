class AnalyticsCountModel {
  final double currentPower;
  final double totalGeneration;
  final double todayGeneration;
  final double totalKwp;

  AnalyticsCountModel({
    required this.currentPower,
    required this.totalGeneration,
    required this.todayGeneration,
    required this.totalKwp,
  });

  factory AnalyticsCountModel.fromJson(Map<String, dynamic> json) {

    
    final currentPower = (json['currentPower'] ?? 0).toDouble();
    final totalGeneration = (json['totalGeneration'] ?? 0).toDouble();
    final todayGeneration = (json['todayGeneration'] ?? 0).toDouble();
    final totalKwp = (json['totalKwp'] ?? 0).toDouble();
    
    
    return AnalyticsCountModel(
      currentPower: currentPower,
      totalGeneration: totalGeneration,
      todayGeneration: todayGeneration,
      totalKwp: totalKwp,
    );
  }

}

