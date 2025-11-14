class DeviceGeneratorModel {
  bool? enabled;
  BasicInfo? basicInfo;
  SocSetting? socSetting;
  GenOption? genPort;
  GenOption? genForce;
  Runtime? runtime;
  Summary? summary;
  String? status;

  DeviceGeneratorModel({
    this.enabled,
    this.basicInfo,
    this.socSetting,
    this.genPort,
    this.genForce,
    this.runtime,
    this.summary,
    this.status,
  });

  factory DeviceGeneratorModel.fromJson(Map<String, dynamic> json) {
    return DeviceGeneratorModel(
      enabled: json['enabled'],
      basicInfo: json['basicInfo'] != null
          ? BasicInfo.fromJson(json['basicInfo'])
          : null,
      socSetting: json['socSetting'] != null
          ? SocSetting.fromJson(json['socSetting'])
          : null,
      genPort:
          json['genPort'] != null ? GenOption.fromJson(json['genPort']) : null,
      genForce:
          json['genForce'] != null ? GenOption.fromJson(json['genForce']) : null,
      runtime:
          json['runtime'] != null ? Runtime.fromJson(json['runtime']) : null,
      summary:
          json['summary'] != null ? Summary.fromJson(json['summary']) : null,
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() => {
        'enabled': enabled,
        'basicInfo': basicInfo?.toJson(),
        'socSetting': socSetting?.toJson(),
        'genPort': genPort?.toJson(),
        'genForce': genForce?.toJson(),
        'runtime': runtime?.toJson(),
        'summary': summary?.toJson(),
        'status': status,
      };
}

class BasicInfo {
  int? powerOutput;
  int? voltageOutput;
  int? capacity;
  int? frequency;
  String? fuelType;

  BasicInfo({
    this.powerOutput,
    this.voltageOutput,
    this.capacity,
    this.frequency,
    this.fuelType,
  });

  factory BasicInfo.fromJson(Map<String, dynamic> json) {
    return BasicInfo(
      powerOutput: json['powerOutput'],
      voltageOutput: json['voltageOutput'],
      capacity: json['capacity'],
      frequency: json['frequency'],
      fuelType: json['fuelType'],
    );
  }

  Map<String, dynamic> toJson() => {
        'powerOutput': powerOutput,
        'voltageOutput': voltageOutput,
        'capacity': capacity,
        'frequency': frequency,
        'fuelType': fuelType,
      };
}

class SocSetting {
  int? startWhenSOCBelow;
  int? stopWhenSOCReaches;
  String? startTime;
  String? runDuration;

  SocSetting({
    this.startWhenSOCBelow,
    this.stopWhenSOCReaches,
    this.startTime,
    this.runDuration,
  });

  factory SocSetting.fromJson(Map<String, dynamic> json) {
    return SocSetting(
      startWhenSOCBelow: json['startWhenSOCBelow'],
      stopWhenSOCReaches: json['stopWhenSOCReaches'],
      startTime: json['startTime'],
      runDuration: json['runDuration'],
    );
  }

  Map<String, dynamic> toJson() => {
        'startWhenSOCBelow': startWhenSOCBelow,
        'stopWhenSOCReaches': stopWhenSOCReaches,
        'startTime': startTime,
        'runDuration': runDuration,
      };
}

class GenOption {
  int? value;
  String? description;

  GenOption({this.value, this.description});

  factory GenOption.fromJson(Map<String, dynamic> json) {
    return GenOption(
      value: json['value'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() => {
        'value': value,
        'description': description,
      };
}

class Runtime {
  int? frequency;
  int? todayEnergy;
  int? totalEnergy;
  String? todayRuntime;
  Phases? phases;

  Runtime({
    this.frequency,
    this.todayEnergy,
    this.totalEnergy,
    this.todayRuntime,
    this.phases,
  });

  factory Runtime.fromJson(Map<String, dynamic> json) {
    return Runtime(
      frequency: json['frequency'],
      todayEnergy: json['todayEnergy'],
      totalEnergy: json['totalEnergy'],
      todayRuntime: json['todayRuntime'],
      phases: json['phases'] != null ? Phases.fromJson(json['phases']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'frequency': frequency,
        'todayEnergy': todayEnergy,
        'totalEnergy': totalEnergy,
        'todayRuntime': todayRuntime,
        'phases': phases?.toJson(),
      };
}

class Phases {
  PhaseData? L1;
  PhaseData? L2;
  PhaseData? L3;

  Phases({this.L1, this.L2, this.L3});

  factory Phases.fromJson(Map<String, dynamic> json) {
    return Phases(
      L1: json['L1'] != null ? PhaseData.fromJson(json['L1']) : null,
      L2: json['L2'] != null ? PhaseData.fromJson(json['L2']) : null,
      L3: json['L3'] != null ? PhaseData.fromJson(json['L3']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'L1': L1?.toJson(),
        'L2': L2?.toJson(),
        'L3': L3?.toJson(),
      };
}

class PhaseData {
  int? voltage;
  int? current;
  int? power;

  PhaseData({this.voltage, this.current, this.power});

  factory PhaseData.fromJson(Map<String, dynamic> json) {
    return PhaseData(
      voltage: json['voltage'],
      current: json['current'],
      power: json['power'],
    );
  }

  Map<String, dynamic> toJson() => {
        'voltage': voltage,
        'current': current,
        'power': power,
      };
}

class Summary {
  int? phaseL1WattSum;
  int? phaseL2WattSum;
  int? phaseL3WattSum;
  int? phaseL1ApparentPowerSum;
  int? phaseL2ApparentPowerSum;
  int? phaseL3ApparentPowerSum;
  int? todayEnergySum;
  int? totalEnergySum;

  Summary({
    this.phaseL1WattSum,
    this.phaseL2WattSum,
    this.phaseL3WattSum,
    this.phaseL1ApparentPowerSum,
    this.phaseL2ApparentPowerSum,
    this.phaseL3ApparentPowerSum,
    this.todayEnergySum,
    this.totalEnergySum,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      phaseL1WattSum: json['phaseL1WattSum'],
      phaseL2WattSum: json['phaseL2WattSum'],
      phaseL3WattSum: json['phaseL3WattSum'],
      phaseL1ApparentPowerSum: json['phaseL1ApparentPowerSum'],
      phaseL2ApparentPowerSum: json['phaseL2ApparentPowerSum'],
      phaseL3ApparentPowerSum: json['phaseL3ApparentPowerSum'],
      todayEnergySum: json['todayEnergySum'],
      totalEnergySum: json['totalEnergySum'],
    );
  }

  Map<String, dynamic> toJson() => {
        'phaseL1WattSum': phaseL1WattSum,
        'phaseL2WattSum': phaseL2WattSum,
        'phaseL3WattSum': phaseL3WattSum,
        'phaseL1ApparentPowerSum': phaseL1ApparentPowerSum,
        'phaseL2ApparentPowerSum': phaseL2ApparentPowerSum,
        'phaseL3ApparentPowerSum': phaseL3ApparentPowerSum,
        'todayEnergySum': todayEnergySum,
        'totalEnergySum': totalEnergySum,
      };
}
