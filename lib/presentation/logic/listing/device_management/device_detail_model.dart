  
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
  });

  factory DeviceDetailModel.fromJson(Map<String, dynamic> json) => DeviceDetailModel(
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