class DeviceModel {
  final String id;
  final String name;
  final bool isSelected;

  DeviceModel({
    required this.id,
    required this.name,
    this.isSelected = false,
  });

  DeviceModel copyWith({
    String? id,
    String? name,
    String? cost,
    bool? isSelected,
  }) {
    return DeviceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

// lib/models/column_model.dart
class ColumnModel {
  final String name;
  final bool isVisible;

  ColumnModel({
    required this.name,
    this.isVisible = true,
  });

  ColumnModel copyWith({
    String? name,
    String? cost,
    bool? isVisible,
  }) {
    return ColumnModel(
      name: name ?? this.name,
      isVisible: isVisible ?? this.isVisible,
    );
  }
}
