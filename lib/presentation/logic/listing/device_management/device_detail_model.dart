class DeviceDetailModel {
  String? deviceName;
  String? plantName;
  String? plantType;
  double? plantLat;
  double? plantLong;
  String? plantRegion;
  String? customerName;
  String? customerPhone;
  String? customerEmail;
  String? installerName;
  String? installerPhone;
  String? installerEmail;
  String? deviceType;
  String? sn;
  String? plantId;
  String? customerId;
  String? currentPower;
  String? autoId;
  String? status;
  String? todayYield;
  String? totalYield;
  String? generationTime;
  String? currentDate;
  Map<String, dynamic>? detail;
  Map<String, dynamic>? hybridInfo;
  Map<String, dynamic>? hybridDetailInfo;
  DeviceOverviewData? deviceOverview;
  int? soc;
  int? soh;
  int? cycles;
  int? highestAlarmLevel;
  String? version;
  List<dynamic>? cellVoltages;
  List<dynamic>? temperatures;
  String? mStatus;
  String? faultStatus;

  DeviceDetailModel({
    this.deviceName,
    this.plantName,
    this.plantType,
    this.plantLat,
    this.plantLong,
    this.plantRegion,
    this.customerName,
    this.customerPhone,
    this.customerEmail,
    this.installerName,
    this.installerPhone,
    this.installerEmail,
    this.deviceType,
    this.sn,
    this.plantId,
    this.customerId,
    this.currentPower,
    this.autoId,
    this.status,
    this.todayYield,
    this.totalYield,
    this.generationTime,
    this.currentDate,
    this.detail,
    this.hybridInfo,
    this.hybridDetailInfo,
    this.deviceOverview,
    this.soc,
    this.soh,
    this.cycles,
    this.highestAlarmLevel,
    this.version,
    this.cellVoltages,
    this.temperatures,
    this.mStatus,
    this.faultStatus,
  });

  factory DeviceDetailModel.fromJson(Map<String, dynamic> json) =>
      DeviceDetailModel(
        deviceName: json["deviceName"]?.toString(),
        plantName: json["plantName"]?.toString(),
        plantType: json["plantType"]?.toString(),
        plantLat: _toDouble(json["plantLat"]),
        plantLong: _toDouble(json["plantLong"]),
        plantRegion: json["plantRegion"]?.toString(),
        customerName: json["customerName"]?.toString(),
        customerPhone: json["customerPhone"]?.toString(),
        customerEmail: json["customerEmail"]?.toString(),
        installerName: json["installerName"]?.toString(),
        installerPhone: json["installerPhone"]?.toString(),
        installerEmail: json["installerEmail"]?.toString(),
        deviceType: json["deviceType"]?.toString(),
        sn: json["sn"]?.toString(),
        plantId: json["plantId"]?.toString(),
        customerId: json["customerId"]?.toString(),
        currentPower: json["currentPower"]?.toString(),
        autoId: json["AutoID"]?.toString(),
        status: json["status"]?.toString(),
        todayYield: json["todayYield"]?.toString(),
        totalYield: json["totalYield"]?.toString(),
        generationTime: json["generationTime"]?.toString(),
        currentDate: json["currentDate"]?.toString(),
        detail: json["detail"] as Map<String, dynamic>?,
        hybridInfo: json["hybridInfo"] as Map<String, dynamic>?,
        hybridDetailInfo: json["hybridDetailInfo"] as Map<String, dynamic>?,
        deviceOverview: json["deviceOverview"] != null
            ? DeviceOverviewData.fromJson(json["deviceOverview"])
            : null,
        soc: json["soc"],
        soh: json["soh"],
        cycles: json["cycles"],
        highestAlarmLevel: json["highestAlarmLevel"],
        version: json["version"]?.toString(),
        cellVoltages: json["cellVoltages"] as List<dynamic>?,
        temperatures: json["temperatures"] as List<dynamic>?,
        mStatus: json["mStatus"]?.toString(),
        faultStatus: json["faultStatus"]?.toString(),
      );

  // Helper method to safely convert any type to double
  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  Map<String, dynamic> toJson() => {
        "deviceName": deviceName,
        "plantName": plantName,
        "plantType": plantType,
        "plantLat": plantLat,
        "plantLong": plantLong,
        "plantRegion": plantRegion,
        "customerName": customerName,
        "customerPhone": customerPhone,
        "customerEmail": customerEmail,
        "installerName": installerName,
        "installerPhone": installerPhone,
        "installerEmail": installerEmail,
        "deviceType": deviceType,
        "sn": sn,
        "plantId": plantId,
        "customerId": customerId,
        "currentPower": currentPower,
        "AutoID": autoId,
        "status": status,
        "todayYield": todayYield,
        "totalYield": totalYield,
        "generationTime": generationTime,
        "currentDate": currentDate,
        "detail": detail,
        "hybridInfo": hybridInfo,
        "hybridDetailInfo": hybridDetailInfo,
        "deviceOverview": deviceOverview?.toJson(),
        "soc": soc,
        "soh": soh,
        "cycles": cycles,
        "highestAlarmLevel": highestAlarmLevel,
        "version": version,
        "cellVoltages": cellVoltages,
        "temperatures": temperatures,
        "mStatus": mStatus,
        "faultStatus": faultStatus,
      };

  DeviceDetailModel copyWith({
    String? deviceName,
    String? plantName,
    String? plantType,
    double? plantLat,
    double? plantLong,
    String? plantRegion,
    String? customerName,
    String? customerPhone,
    String? customerEmail,
    String? installerName,
    String? installerPhone,
    String? installerEmail,
    String? deviceType,
    String? sn,
    String? plantId,
    String? customerId,
    String? currentPower,
    String? autoId,
    String? status,
    String? todayYield,
    String? totalYield,
    String? generationTime,
    String? currentDate,
    Map<String, dynamic>? detail,
    Map<String, dynamic>? hybridInfo,
    Map<String, dynamic>? hybridDetailInfo,
    DeviceOverviewData? deviceOverview,
    int? soc,
    int? soh,
    int? cycles,
    int? highestAlarmLevel,
    String? version,
    List<dynamic>? cellVoltages,
    List<dynamic>? temperatures,
    String? mStatus,
    String? faultStatus,
  }) {
    return DeviceDetailModel(
      deviceName: deviceName ?? this.deviceName,
      plantName: plantName ?? this.plantName,
      plantType: plantType ?? this.plantType,
      plantLat: plantLat ?? this.plantLat,
      plantLong: plantLong ?? this.plantLong,
      plantRegion: plantRegion ?? this.plantRegion,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      customerEmail: customerEmail ?? this.customerEmail,
      installerName: installerName ?? this.installerName,
      installerPhone: installerPhone ?? this.installerPhone,
      installerEmail: installerEmail ?? this.installerEmail,
      deviceType: deviceType ?? this.deviceType,
      sn: sn ?? this.sn,
      plantId: plantId ?? this.plantId,
      customerId: customerId ?? this.customerId,
      currentPower: currentPower ?? this.currentPower,
      autoId: autoId ?? this.autoId,
      status: status ?? this.status,
      todayYield: todayYield ?? this.todayYield,
      totalYield: totalYield ?? this.totalYield,
      generationTime: generationTime ?? this.generationTime,
      currentDate: currentDate ?? this.currentDate,
      detail: detail ?? this.detail,
      hybridInfo: hybridInfo ?? this.hybridInfo,
      hybridDetailInfo: hybridDetailInfo ?? this.hybridDetailInfo,
      deviceOverview: deviceOverview ?? this.deviceOverview,
      soc: soc ?? this.soc,
      soh: soh ?? this.soh,
      cycles: cycles ?? this.cycles,
      highestAlarmLevel: highestAlarmLevel ?? this.highestAlarmLevel,
      version: version ?? this.version,
      cellVoltages: cellVoltages ?? this.cellVoltages,
      temperatures: temperatures ?? this.temperatures,
      mStatus: mStatus ?? this.mStatus,
      faultStatus: faultStatus ?? this.faultStatus,
    );
  }

  @override
  String toString() {
    return 'DeviceDetailModel(deviceName: $deviceName, plantName: $plantName, sn: $sn, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is DeviceDetailModel &&
        other.deviceName == deviceName &&
        other.plantName == plantName &&
        other.sn == sn &&
        other.plantId == plantId;
  }

  @override
  int get hashCode {
    return deviceName.hashCode ^
        plantName.hashCode ^
        sn.hashCode ^
        plantId.hashCode;
  }
}

class DeviceOverviewData {
  String? deviceId;
  String? deviceName;
  String? serialNumber;
  String? deviceType;
  int? status;
  double? currentPower;
  double? todayGeneration;
  double? totalGeneration;
  double? totalHours;
  String? lastUpdate;
  PlantInfo? plant;
  WeatherInfo? weather;
  int? soc;

  DeviceOverviewData({
    this.deviceId,
    this.deviceName,
    this.serialNumber,
    this.deviceType,
    this.status,
    this.currentPower,
    this.todayGeneration,
    this.totalGeneration,
    this.totalHours,
    this.lastUpdate,
    this.plant,
    this.weather,
    this.soc,
  });

  factory DeviceOverviewData.fromJson(Map<String, dynamic> json) =>
      DeviceOverviewData(
        deviceId: json["deviceId"]?.toString(),
        deviceName: json["deviceName"]?.toString(),
        serialNumber: json["serialNumber"]?.toString(),
        deviceType: json["deviceType"]?.toString(),
        status: (json["status"] as num?)?.toInt(),
        currentPower: (json["currentPower"] as num?)?.toDouble(),
        todayGeneration: (json["todayGeneration"] as num?)?.toDouble(),
        totalGeneration: (json["totalGeneration"] as num?)?.toDouble(),
        totalHours: (json["totalHours"] as num?)?.toDouble(),
        lastUpdate: json["lastUpdate"]?.toString(),
        plant: json["plant"] != null ? PlantInfo.fromJson(json["plant"]) : null,
        weather: json["weather"] != null
            ? WeatherInfo.fromJson(json["weather"])
            : null,
        soc: (json["soc"] as num?)?.toInt(),
      );

  Map<String, dynamic> toJson() => {
        "deviceId": deviceId,
        "deviceName": deviceName,
        "serialNumber": serialNumber,
        "deviceType": deviceType,
        "status": status,
        "currentPower": currentPower,
        "todayGeneration": todayGeneration,
        "totalGeneration": totalGeneration,
        "totalHours": totalHours,
        "lastUpdate": lastUpdate,
        "plant": plant?.toJson(),
        "weather": weather?.toJson(),
        "soc": soc,
      };
}

class PlantInfo {
  String? id;
  String? name;
  String? autoId;

  PlantInfo({this.id, this.name, this.autoId});

  factory PlantInfo.fromJson(Map<String, dynamic> json) => PlantInfo(
        id: json["id"]?.toString(),
        name: json["name"]?.toString(),
        autoId: json["autoId"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "autoId": autoId,
      };
}

class WeatherInfo {
  double? temperature;
  int? weatherCode;
  String? weatherDescription;
  int? humidity;
  double? windSpeed;
  int? windDirection;
  double? precipitation;
  int? cloudCover;
  double? uvIndex;

  WeatherInfo({
    this.temperature,
    this.weatherCode,
    this.weatherDescription,
    this.humidity,
    this.windSpeed,
    this.windDirection,
    this.precipitation,
    this.cloudCover,
    this.uvIndex,
  });

  factory WeatherInfo.fromJson(Map<String, dynamic> json) => WeatherInfo(
        temperature: (json["temperature"] as num?)?.toDouble(),
        weatherCode: (json["weatherCode"] as num?)?.toInt(),
        weatherDescription: json["weatherDescription"]?.toString(),
        humidity: (json["humidity"] as num?)?.toInt(),
        windSpeed: (json["windSpeed"] as num?)?.toDouble(),
        windDirection: (json["windDirection"] as num?)?.toInt(),
        precipitation: (json["precipitation"] as num?)?.toDouble(),
        cloudCover: (json["cloudCover"] as num?)?.toInt(),
        uvIndex: (json["uvIndex"] as num?)?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "temperature": temperature,
        "weatherCode": weatherCode,
        "weatherDescription": weatherDescription,
        "humidity": humidity,
        "windSpeed": windSpeed,
        "windDirection": windDirection,
        "precipitation": precipitation,
        "cloudCover": cloudCover,
        "uvIndex": uvIndex,
      };
}
