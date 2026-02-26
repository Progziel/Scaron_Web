class NotificationPreferencesModel {
  bool? allowDeviceAlerts;
  bool? allowFirmwareAlerts;
  bool? allowLoginAlerts;
  String? userId;

  NotificationPreferencesModel({
    this.allowDeviceAlerts,
    this.allowFirmwareAlerts,
    this.allowLoginAlerts,
    this.userId,
  });

  factory NotificationPreferencesModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? {};
    return NotificationPreferencesModel(
      allowDeviceAlerts: data['allowDeviceAlerts'] as bool? ?? false,
      allowFirmwareAlerts: data['allowFirmwareAlerts'] as bool? ?? false,
      allowLoginAlerts: data['allowLoginAlerts'] as bool? ?? false,
      userId: data['userId'] as String?, // Optional, may not be in GET response
    );
  }

  Map<String, dynamic> toJson() => {
        "allowDeviceAlerts": allowDeviceAlerts,
        "allowFirmwareAlerts": allowFirmwareAlerts,
        "allowLoginAlerts": allowLoginAlerts,
        "userId": userId, // Will be set from localStorage when sending updates
      };

  NotificationPreferencesModel copyWith({
    bool? allowDeviceAlerts,
    bool? allowFirmwareAlerts,
    bool? allowLoginAlerts,
    String? userId,
  }) {
    return NotificationPreferencesModel(
      allowDeviceAlerts: allowDeviceAlerts ?? this.allowDeviceAlerts,
      allowFirmwareAlerts: allowFirmwareAlerts ?? this.allowFirmwareAlerts,
      allowLoginAlerts: allowLoginAlerts ?? this.allowLoginAlerts,
      userId: userId ?? this.userId,
    );
  }
}
