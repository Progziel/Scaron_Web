class EnergyNode {
  final String id;
  final String deviceType;
  final String? sn;
  final String? createdAt;
  final String? customerId;
  final String? plantId;
  final String? lastCallTime;
  final List<EnergyNode> children;

  EnergyNode({
    required this.id,
    required this.deviceType,
    this.sn,
    this.createdAt,
    this.customerId,
    this.plantId,
    this.lastCallTime,
    this.children = const [],
  });

  String get label {
    switch (deviceType) {
      case 'INVERTER':
        return 'Inverter';
      case 'BATTERY':
        return 'Battery';
      case 'GATEWAY':
        return 'Gateway';
      case 'PLANT':
        return 'Plant';
      default:
        return id;
    }
  }

  EnergyNode copyWith({
    String? id,
    String? deviceType,
    String? sn,
    String? createdAt,
    String? customerId,
    String? plantId,
    String? lastCallTime,
    List<EnergyNode>? children,
  }) {
    return EnergyNode(
      id: id ?? this.id,
      deviceType: deviceType ?? this.deviceType,
      sn: sn ?? this.sn,
      createdAt: createdAt ?? this.createdAt,
      customerId: customerId ?? this.customerId,
      plantId: plantId ?? this.plantId,
      lastCallTime: plantId ?? this.lastCallTime,
      children: children ?? this.children,
    );
  }

  factory EnergyNode.fromJson(Map<String, dynamic> json) {
    return EnergyNode(
      id: json['id'] as String,
      deviceType: json['deviceType'] as String,
      sn: json['sn'] as String?,
      createdAt: json['createdAt'] as String?,
      customerId: json['customerId'] as String?,
      plantId: json['plantId'] as String?,
      lastCallTime: json['lastCallTime'] as String?,
      children: (json['children'] as List<dynamic>?)
              ?.map((child) => EnergyNode.fromJson(child as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'deviceType': deviceType,
      if (sn != null) 'sn': sn,
      if (createdAt != null) 'createdAt': createdAt,
      if (customerId != null) 'customerId': customerId,
      if (plantId != null) 'plantId': plantId,
      'children': children.map((child) => child.toJson()).toList(),
    };
  }
}