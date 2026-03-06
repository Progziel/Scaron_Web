enum UserRole { all, admin, subAdmin, installer, distributor, endUser }

String userRoleToString(UserRole role) {
  switch (role) {
    case UserRole.all:
      return "All Users";
    case UserRole.admin:
      return "ADMIN";
    case UserRole.subAdmin:
      return "SUB_ADMIN";
    case UserRole.installer:
      return "INSTALLER";
    case UserRole.distributor:
      return "DISTRIBUTOR";
    case UserRole.endUser:
      return "CUSTOMER";
  }
}

UserRole stringToUserRole(String role) {
  final normalizedRole = role.toUpperCase().trim();
  switch (normalizedRole) {
    case "ADMIN":
      return UserRole.admin;
    case "SUB_ADMIN":
    case "SUBADMIN":
      return UserRole.subAdmin;
    case "INSTALLER":
      return UserRole.installer;
    case "DISTRIBUTOR":
      return UserRole.distributor;
    case "CUSTOMER":
    case "ENDUSER":
    case "END_USER":
      return UserRole.endUser;
    default:
      return UserRole.endUser;
  }
}

class UserModel {
  final String? id;
  final String? name;
  final String? email;
  final String? profileImage;
  final UserRole? role;
  final String? phoneNumber;
  final String? address;
  final bool? isActive;
  final String? accessToken;
  final String? refreshToken;
  final bool? TFA_enabled;
  final String? parentId;
  final String? underName;
  final UserRole? underRole;
  final bool? allowDeviceCreation;
  final bool? allowUserCreation;
  final bool? allowPlantCreation;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.profileImage,
    this.role,
    this.phoneNumber,
    this.address,
    this.isActive,
    this.accessToken,
    this.refreshToken,
    this.TFA_enabled,
    this.parentId,
    this.underName,
    this.underRole,
    this.allowDeviceCreation,
    this.allowUserCreation,
    this.allowPlantCreation,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json['id'] ?? json['userId'])?.toString(),
      name: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      profileImage: json['imageUrl'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      address: json['address'] as String?,
      isActive: json['IsActive'] as bool? ?? true,
      role: stringToUserRole(json['role'] as String? ?? ''),
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      TFA_enabled: json['TFA_enabled'] as bool?,
      parentId: json['parentId'] as String?,
      underName: json['underName'] as String?,
      underRole: json['underRole'] != null
          ? stringToUserRole(json['underRole'] as String)
          : null,
      allowDeviceCreation: json['allowDeviceCreation'] as bool?,
      allowUserCreation: json['allowUserCreation'] as bool?,
      allowPlantCreation: json['allowPlantCreation'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': name,
      'email': email,
      'role': role != null ? userRoleToString(role!) : null,
      'imageUrl': profileImage,
      'phoneNumber': phoneNumber,
      'address': address,
      'IsActive': isActive,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      // ✅ ADDED FIELDS
      'allowDeviceCreation': allowDeviceCreation,
      'allowUserCreation': allowUserCreation,
      'allowPlantCreation': allowPlantCreation,
    };
  }

  Map<String, dynamic> toLocalJson() {
    return {
      'id': id,
      'fullName': name,
      'email': email,
      'role': role != null ? userRoleToString(role!) : null,
      'imageUrl': profileImage,
      'phoneNumber': phoneNumber,
      'address': address,
      'IsActive': isActive,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'TFA_enabled': TFA_enabled,
      'parentId': parentId,
      'underName': underName,
      'underRole': underRole != null ? userRoleToString(underRole!) : null,
      'allowDeviceCreation': allowDeviceCreation,
      'allowUserCreation': allowUserCreation,
      'allowPlantCreation': allowPlantCreation,
    };
  }

  Map<String, dynamic> toUpdateJson() {
    return {
      'userId': id,
      'fullName': name,
      'imageUrl': profileImage,
      'phoneNumber': phoneNumber,
      'address': address,
      'parentId': parentId,
      'TFA_enabled': TFA_enabled,
      'allowDeviceCreation': allowDeviceCreation,
      'allowUserCreation': allowUserCreation,
      'allowPlantCreation': allowPlantCreation,
    };
  }

  factory UserModel.dummy({UserRole? role}) => UserModel(
        id: "1",
        email: "drewcano@gmail.com",
        name: "Drew Cano",
        phoneNumber: "+1234567890",
        address: "123 Main St",
        role: role ?? UserRole.admin,
        isActive: true,
        parentId: null,
        underName: null,
        underRole: null,
        TFA_enabled: false,
        allowDeviceCreation: true,
        allowUserCreation: true,
        allowPlantCreation: true,
      );

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImage,
    UserRole? role,
    String? phoneNumber,
    String? address,
    bool? isActive,
    String? accessToken,
    String? refreshToken,
    bool? TFA_enabled,
    String? parentId,
    String? underName,
    UserRole? underRole,
    bool? allowDeviceCreation,
    bool? allowUserCreation,
    bool? allowPlantCreation,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      role: role ?? this.role,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      isActive: isActive ?? this.isActive,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      TFA_enabled: TFA_enabled ?? this.TFA_enabled,
      parentId: parentId ?? this.parentId,
      underName: underName ?? this.underName,
      underRole: underRole ?? this.underRole,
      allowDeviceCreation: allowDeviceCreation ?? this.allowDeviceCreation,
      allowUserCreation: allowUserCreation ?? this.allowUserCreation,
      allowPlantCreation: allowPlantCreation ?? this.allowPlantCreation,
    );
  }
}
