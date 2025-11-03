import 'package:elios_app/data/models/user_model/user_model.dart';
class OtherUserModel {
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
  final String? parentId;
  final String? underName;
  final UserRole? underRole;
  final bool? tfaEnabled;
  final bool? allowDeviceCreation;
  final bool? allowUserCreation;
  final bool? allowPlantCreation;

  OtherUserModel({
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
    this.parentId,
    this.underName,
    this.underRole,
    this.tfaEnabled,
    this.allowDeviceCreation,
    this.allowUserCreation,
    this.allowPlantCreation,
  });

  factory OtherUserModel.fromJson(Map<String, dynamic> json) {
    return OtherUserModel(
      id: json['id']?.toString(),
      name: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      profileImage: json['imageUrl'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      address: json['address'] as String?,
      isActive: json['IsActive'] as bool? ?? true,
      role: stringToUserRole(json['role'] as String? ?? ''),
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      parentId: json['parentId'] as String?,
      underName: json['underName'] as String?,
      tfaEnabled: json['TFA_enabled'] as bool?,
      underRole: json['underRole'] != null ? stringToUserRole(json['underRole'] as String) : null,
      allowDeviceCreation: json['allowDeviceCreation'] as bool?,
      allowUserCreation: json['allowUserCreation'] as bool?,
      allowPlantCreation: json['allowPlantCreation'] as bool?,
    );
  }

  factory OtherUserModel.fromOtherUserModel(OtherUserModel user) => OtherUserModel(
        id: user.id,
        name: user.name,
        email: user.email,
        profileImage: user.profileImage,
        role: user.role,
        phoneNumber: user.phoneNumber,
        address: user.address,
        isActive: user.isActive,
        accessToken: user.accessToken,
        refreshToken: user.refreshToken,
        parentId: user.parentId,
        underName: user.underName,
        underRole: user.underRole,
        tfaEnabled: user.tfaEnabled,
        allowDeviceCreation: user.allowDeviceCreation,
        allowUserCreation: user.allowUserCreation,
        allowPlantCreation: user.allowPlantCreation,
      );

  Map<String, dynamic> toJson() {
    return {
      'userId': id,
      'fullName': name,
      'imageUrl': profileImage,
      'phoneNumber': phoneNumber,
      'address': address,
      'parentId': parentId,
      'TFA_enabled': tfaEnabled,
      'allowDeviceCreation': allowDeviceCreation,
      'allowUserCreation': allowUserCreation,
      'allowPlantCreation': allowPlantCreation,
    };
  }

  factory OtherUserModel.dummy({UserRole? role}) => OtherUserModel(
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
        tfaEnabled: false,
        allowDeviceCreation: true,
        allowUserCreation: true,
        allowPlantCreation: true,
      );

  // ✅ COMPLETE copyWith METHOD
  OtherUserModel copyWith({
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
    String? parentId,
    String? underName,
    UserRole? underRole,
    bool? tfaEnabled,
    bool? allowDeviceCreation,
    bool? allowUserCreation,
    bool? allowPlantCreation,
  }) {
    print('[OtherUserModel.copyWith] called with device=$allowDeviceCreation, user=$allowUserCreation, plant=$allowPlantCreation');
    return OtherUserModel(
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
      parentId: parentId ?? this.parentId,
      underName: underName ?? this.underName,
      underRole: underRole ?? this.underRole,
      tfaEnabled: tfaEnabled ?? this.tfaEnabled,
      allowDeviceCreation: allowDeviceCreation ?? this.allowDeviceCreation,
      allowUserCreation: allowUserCreation ?? this.allowUserCreation,
      allowPlantCreation: allowPlantCreation ?? this.allowPlantCreation,
    );
  }
}