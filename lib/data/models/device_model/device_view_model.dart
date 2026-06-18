class DeviceViewModel {
  int? currentPower;
  String? autoId;
  String? status;
  String? goodsId;
  String? modelName;
  String? goodsName;
  String? todayYield;
  String? totalYield;
  String? generationTime;
  String? dataTime;
  String? capacity;
  String? deviceType;
  String? customerEmail;
  String? sn;

  DeviceViewModel({
    this.currentPower,
    this.autoId,
    this.status,
    this.goodsId,
    this.modelName,
    this.goodsName,
    this.todayYield,
    this.totalYield,
    this.generationTime,
    this.dataTime,
    this.capacity,
    this.deviceType,
    this.customerEmail,
    this.sn,
  });

  factory DeviceViewModel.fromJson(Map<String, dynamic> json) {
    return DeviceViewModel(
      currentPower: _parseToInt(json["currentPower"]),
      autoId: json["AutoID"]?.toString(),
      status: json["status"]?.toString(),
      goodsId: json["GoodsID"]?.toString(),
      modelName: json["ModelName"]?.toString(),
      goodsName: json["GoodsName"]?.toString(),
      todayYield: json["todayYield"],
      totalYield: json["totalYield"],
      generationTime: json["generationTime"]?.toString(),
      dataTime: json["DataTime"]?.toString(),
      capacity: json["capacity"],
      deviceType: json["deviceType"]?.toString(),
      customerEmail: json["customerEmail"]?.toString(),
      sn: json["sn"]?.toString(),
    );
  }

  /// Helper method to safely parse dynamic values to int
  static int? _parseToInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      // Try to parse string to int
      final parsed = int.tryParse(value);
      if (parsed != null) return parsed;
      // Try to parse as double first, then convert to int
      final parsedDouble = double.tryParse(value);
      return parsedDouble?.toInt();
    }
    return null;
  }

  Map<String, dynamic> toJson() => {
        "currentPower": currentPower,
        "AutoID": autoId,
        "status": status,
        "GoodsID": goodsId,
        "ModelName": modelName,
        "GoodsName": goodsName,
        "todayYield": todayYield,
        "totalYield": totalYield,
        "generationTime": generationTime,
        "DataTime": dataTime,
        "capacity": capacity,
        "deviceType": deviceType,
      };

  /// Helper method to get device display name
  String get displayName =>
      goodsName ?? modelName ?? autoId ?? 'Unknown Device';

  /// Helper method to check if device is online
  bool get isOnline => status?.toLowerCase() == 'online';

  /// Helper method to check if device is offline
  bool get isOffline => status?.toLowerCase() == 'offline';

  /// Helper method to check if device has fault
  bool get hasFault => status?.toLowerCase() == 'fault';

  /// Get current power in kW
  double get currentPowerKW => (currentPower ?? 0) / 1000.0;

  // /// Get today yield in kWh
  // double get todayYieldKWh => (todayYield ?? 0) / 1000.0;

  // /// Get total yield in kWh
  // double get totalYieldKWh => (totalYield ?? 0) / 1000.0;
}
