class DeviceReportModel {
  final String? inTime;
  final double? production;
  final double? powerGrid;
  final double? powerBattery;
  final double? epsload;
  final double? couple;
  final double? consumedDirectly;
  final double? consumption;
  final double? soc;
  final String? sn;

  DeviceReportModel({
    this.inTime,
    this.production,
    this.powerGrid,
    this.powerBattery,
    this.epsload,
    this.couple,
    this.consumedDirectly,
    this.consumption,
    this.soc,
    this.sn,
  });

  factory DeviceReportModel.fromJson(Map<String, dynamic> json) {
    return DeviceReportModel(
      inTime: json['inTime'] as String?,
      production: _toDouble(json['Production']),
      powerGrid: _toDouble(json['powerGrid']),
      powerBattery: _toDouble(json['powerBattery']),
      epsload: _toDouble(json['epsload']),
      couple: _toDouble(json['couple']),
      consumedDirectly: _toDouble(json['ConsumedDirectly']),
      consumption: _toDouble(json['Consumption']),
      soc: _toDouble(json['SOC']),
      sn: json['sn'] as String?,
    );
  }

  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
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
      'sn': sn,
    };
  }

  @override
  String toString() {
    return 'DeviceReportModel(inTime: $inTime, production: $production, powerGrid: $powerGrid, soc: $soc, sn: $sn)';
  }
}

