class DeviceBatteryGraphModel {
  String? sn;
  String? time;
  double? avgTemp;
  double? batteryChg;
  double? batteryDischg;
  double? power;
  double? soc;
  double? voltage;

  DeviceBatteryGraphModel({
    this.sn,
    this.time,
    this.avgTemp,
    this.batteryChg,
    this.batteryDischg,
    this.power,
    this.soc,
    this.voltage,
  });

  factory DeviceBatteryGraphModel.fromJson(Map<String, dynamic> json) {
    return DeviceBatteryGraphModel(
      sn: json['sn'] as String?,
      time: json['time'] as String?,
      avgTemp: (json['avgTemp'] as num?)?.toDouble(),
      batteryChg: (json['batteryChg'] as num?)?.toDouble(),
      batteryDischg: (json['batteryDischg'] as num?)?.toDouble(),
      power: (json['power'] as num?)?.toDouble(),
      soc: (json['soc'] as num?)?.toDouble(),
      voltage: (json['voltage'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sn': sn,
      'time': time,
      'avgTemp': avgTemp,
      'batteryChg': batteryChg,
      'batteryDischg': batteryDischg,
      'power': power,
      'soc': soc,
      'voltage': voltage,
    };
  }
}