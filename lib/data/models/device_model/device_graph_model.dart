class DeviceGraphModel {
  String? inTime;
  num? day;
  num? month;
  num? production;
  num? powerGrid;
  num? powerBattery;
  num? powerToGrid;
  num? powerFromGrid;
  num? powerToBattery;
  num? powerFromBattery;
  num? epsload;
  num? couple;
  num? consumedDirectly;
  num? consumption;
  num? soc;

  DeviceGraphModel({
    this.inTime,
    this.day,
    this.month,
    this.production,
    this.powerGrid,
    this.powerBattery,
    this.powerToGrid,
    this.powerFromGrid,
    this.powerToBattery,
    this.powerFromBattery,
    this.epsload,
    this.couple,
    this.consumedDirectly,
    this.consumption,
    this.soc,
  });

  factory DeviceGraphModel.fromJson(Map<String, dynamic> json) {
    // Calculate Grid: For day use powerGrid, for month/year use powerToGrid - powerFromGrid
    num? calculatedGrid;
    if (json.containsKey('powerGrid')) {
      calculatedGrid = json['powerGrid'] as num?;
    } else if (json.containsKey('powerToGrid') || json.containsKey('powerFromGrid')) {
      final toGrid = (json['powerToGrid'] as num?)?.toDouble() ?? 0.0;
      final fromGrid = (json['powerFromGrid'] as num?)?.toDouble() ?? 0.0;
      calculatedGrid = toGrid - fromGrid;
    }

    // Calculate Battery: For day use powerBattery, for month/year use powerToBattery - powerFromBattery
    num? calculatedBattery;
    if (json.containsKey('powerBattery')) {
      calculatedBattery = json['powerBattery'] as num?;
    } else if (json.containsKey('powerToBattery') || json.containsKey('powerFromBattery')) {
      final toBattery = (json['powerToBattery'] as num?)?.toDouble() ?? 0.0;
      final fromBattery = (json['powerFromBattery'] as num?)?.toDouble() ?? 0.0;
      calculatedBattery = toBattery - fromBattery;
    }

    return DeviceGraphModel(
      inTime: json['inTime'] as String?,
      day: json['day'] as num?,
      month: json['month'] as num?,
      production: json['Production'] as num?,
      powerGrid: calculatedGrid,
      powerBattery: calculatedBattery,
      powerToGrid: json['powerToGrid'] as num?,
      powerFromGrid: json['powerFromGrid'] as num?,
      powerToBattery: json['powerToBattery'] as num?,
      powerFromBattery: json['powerFromBattery'] as num?,
      epsload: json['epsload'] as num?,
      couple: json['couple'] as num?,
      consumedDirectly: json['ConsumedDirectly'] as num?,
      consumption: json['Consumption'] as num?,
      soc: json['SOC'] as num?,
    );
  }

  // Get time label for X-axis based on available fields
  String get timeLabel {
    if (inTime != null) return inTime!;
    if (day != null) return day!.toString();
    if (month != null) return month!.toString();
    return '';
  }

  Map<String, dynamic> toJson() {
    return {
      'inTime': inTime,
      'day': day,
      'month': month,
      'Production': production,
      'powerGrid': powerGrid,
      'powerBattery': powerBattery,
      'powerToGrid': powerToGrid,
      'powerFromGrid': powerFromGrid,
      'powerToBattery': powerToBattery,
      'powerFromBattery': powerFromBattery,
      'epsload': epsload,
      'couple': couple,
      'ConsumedDirectly': consumedDirectly,
      'Consumption': consumption,
      'SOC': soc,
    };
  }
}