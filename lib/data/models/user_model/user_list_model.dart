
class UserListModel {
  final String? id;
  final String? email;
  final String? fullName;
  final String? role;
  final String? imageUrl;
  final bool? isActive;
  final ParentModel? parent;
  // Aggregate counts (if API returns them alongside list)
  final int? active;     // maps from "Active"
  final int? inactive;   // maps from "InActive"

  UserListModel({
    this.id,
    this.email,
    this.fullName,
    this.role,
    this.imageUrl,
    this.isActive,
    this.parent,
    this.active,
    this.inactive,
  });

  factory UserListModel.fromJson(Map<String, dynamic> json) {
    return UserListModel(
      id: json['id'] as String?,
      email: json['email'] as String?,
      fullName: json['fullName'] as String?,
      role: json['role'] as String?,
      imageUrl: json['imageUrl'] as String?,
      isActive: json['IsActive'] as bool?,
      parent:
          json['parent'] != null ? ParentModel.fromJson(json['parent']) : null,
      active: json['Active'] as int?,
      inactive: json['InActive'] as int?,
    );
  }
}

class ParentModel {
  final String? id;
  final String? email;
  final String? fullName;
  final String? role;
  final String? imageUrl;

  ParentModel({
    this.id,
    this.email,
    this.fullName,
    this.role,
    this.imageUrl,
  });

  factory ParentModel.fromJson(Map<String, dynamic> json) {
    return ParentModel(
      id: json['id'] as String?,
      email: json['email'] as String?,
      fullName: json['fullName'] as String?,
      role: json['role'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }
}
