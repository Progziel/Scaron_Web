class SubAdminModel {
  final String id;
  final String name;
  bool isSelected;

  SubAdminModel({
    required this.id,
    required this.name,
    this.isSelected = false,
  });

  SubAdminModel copyWith({
    String? id,
    String? name,
    bool? isSelected,
  }) {
    return SubAdminModel(
      id: id ?? this.id,
      name: name ?? this.name,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}