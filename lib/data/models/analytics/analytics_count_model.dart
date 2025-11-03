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
    print('Parsing AnalyticsCountModel from JSON: $json');
    
    final currentPower = (json['currentPower'] ?? 0).toDouble();
    final totalGeneration = (json['totalGeneration'] ?? 0).toDouble();
    final todayGeneration = (json['todayGeneration'] ?? 0).toDouble();
    final totalKwp = (json['totalKwp'] ?? 0).toDouble();
    
    print('Parsed values: currentPower=$currentPower, totalGeneration=$totalGeneration, todayGeneration=$todayGeneration, totalKwp=$totalKwp');
    
    return AnalyticsCountModel(
      currentPower: currentPower,
      totalGeneration: totalGeneration,
      todayGeneration: todayGeneration,
      totalKwp: totalKwp,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentPower': currentPower,
      'totalGeneration': totalGeneration,
      'todayGeneration': todayGeneration,
      'totalKwp': totalKwp,
    };
  }
}

