class DeviceFlowModel {
  final String id;
  final String deviceType;
  final List<DeviceFlowChild> children;

  DeviceFlowModel({
    required this.id,
    required this.deviceType,
    required this.children,
  });

  factory DeviceFlowModel.fromJson(Map<String, dynamic> json) {
    return DeviceFlowModel(
      id: json['id']?.toString() ?? '',
      deviceType: json['deviceType']?.toString() ?? '',
      children: (json['children'] as List<dynamic>?)
              ?.map((child) => DeviceFlowChild.fromJson(child as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'deviceType': deviceType,
      'children': children.map((child) => child.toJson()).toList(),
    };
  }
}

class DeviceFlowChild {
  final double value;
  final String deviceType;
  final String id;

  DeviceFlowChild({
    required this.value,
    required this.deviceType,
    required this.id,
  });

  factory DeviceFlowChild.fromJson(Map<String, dynamic> json) {
    return DeviceFlowChild(
      value: (json['value'] as num?)?.toDouble() ?? 0.0,
      deviceType: json['deviceType']?.toString() ?? '',
      id: json['id']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'deviceType': deviceType,
      'id': id,
    };
  }
}

