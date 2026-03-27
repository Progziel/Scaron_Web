class DeviceFlowModel {
  final String id;
  final String deviceType;
  final List<DeviceFlowChild> children;
  final Map<String, dynamic>? meta;

  DeviceFlowModel({
    required this.id,
    required this.deviceType,
    required this.children,
    this.meta,
  });

  factory DeviceFlowModel.fromJson(Map<String, dynamic> json) {
    try {
      final childrenList = json['children'] as List<dynamic>? ?? [];
      List<DeviceFlowChild> parsedChildren = [];
      Map<String, dynamic>? metaData;

      // Extract new node properties vs legacy properties
      for (var c in childrenList) {
        final childMap = Map<String, dynamic>.from(c as Map);
        final String type = (childMap['deviceType']?.toString() ?? '').toLowerCase();

        if (type == 'nodes') {
          if (childMap['value'] is Map) {
            final valueMap = childMap['value'] as Map;
            valueMap.forEach((key, val) {
              parsedChildren.add(DeviceFlowChild(
                id: '${key}_node'.toLowerCase(),
                deviceType: key.toString(),
                value: val.toString(),
              ));
            });
          }
        } else if (type == 'meta') {
          if (childMap['value'] is Map) {
            metaData = Map<String, dynamic>.from(childMap['value']);
          }
        } else {
          // Fallback mapping if API is randomly flipped back to perfectly clean legacy payload
          parsedChildren.add(DeviceFlowChild.fromJson(childMap));
        }
      }

      // Inject SOC data into the Battery UI label dynamically
      for (int i = 0; i < parsedChildren.length; i++) {
        if (parsedChildren[i].deviceType.toLowerCase() == 'battery' && metaData != null && metaData.containsKey('SOC')) {
          final p = parsedChildren[i];
          parsedChildren[i] = DeviceFlowChild(id: p.id, deviceType: p.deviceType, value: '${p.value} - SOC: ${metaData['SOC']}%');
        }
      }

      return DeviceFlowModel(
        id: json['id']?.toString() ?? '',
        deviceType: json['deviceType']?.toString() ?? '',
        children: parsedChildren,
        meta: metaData,
      );
    } catch (e) {
      print('=== ERROR PARSING DeviceFlowModel JSON: $e ===');
      return DeviceFlowModel(id: '', deviceType: '', children: []);
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'deviceType': deviceType,
      'meta': meta,
      'children': children.map((child) => child.toJson()).toList(),
    };
  }
}

class DeviceFlowChild {
  final String value;
  final String deviceType;
  final String id;

  DeviceFlowChild({
    required this.value,
    required this.deviceType,
    required this.id,
  });

  factory DeviceFlowChild.fromJson(Map<String, dynamic> json) {
    try {
      return DeviceFlowChild(
        value: json['value']?.toString() ?? '0',
        deviceType: json['deviceType']?.toString() ?? '',
        id: json['id']?.toString() ?? '',
      );
    } catch (e) {
      print('=== ERROR PARSING DeviceFlowChild JSON: $e ===');
      return DeviceFlowChild(value: '0', deviceType: 'Unknown', id: '');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'deviceType': deviceType,
      'id': id,
    };
  }
}

