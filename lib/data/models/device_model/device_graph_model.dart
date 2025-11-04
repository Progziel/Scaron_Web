class DeviceGraphModel {
  String? inTime;
  num? production;
  num? powerGrid;
  num? powerBattery;
  num? epsload;
  num? couple;
  num? consumedDirectly;
  num? consumption;
  num? soc;

  DeviceGraphModel({
    this.inTime,
    this.production,
    this.powerGrid,
    this.powerBattery,
    this.epsload,
    this.couple,
    this.consumedDirectly,
    this.consumption,
    this.soc,
  });

  factory DeviceGraphModel.fromJson(Map<String, dynamic> json) {
    return DeviceGraphModel(
      inTime: json['inTime'] as String?,
      production: json['Production'] as num?,
      powerGrid: json['powerGrid'] as num?,
      powerBattery: json['powerBattery'] as num?,
      epsload: json['epsload'] as num?,
      couple: json['couple'] as num?,
      consumedDirectly: json['ConsumedDirectly'] as num?,
      consumption: json['Consumption'] as num?,
      soc: json['SOC'] as num?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'inTime': inTime,
      'Production': production,
      'powerGrid': powerGrid,
      'powerBattery': powerBattery,
      'epsload': epsload,
      'couple': couple,
      'ConsumedDirectly': consumedDirectly,
      'Consumption': consumption,
      'SOC': soc,
    };
  }
}