import 'package:elios_app/core/utils/validation_util.dart';

class MultiUserModel {
  String? id;
  String? email;
  String? fullName;
  String? phone;
  String? role;
  String? parentId;
  String? createdAt;

  MultiUserModel({
    this.id,
    this.email,
    this.fullName,
    this.phone,
    this.role,
    this.parentId,
    this.createdAt,
  });

  factory MultiUserModel.fromJson(Map<String, dynamic> json) => MultiUserModel(
        id: json["id"],
        email: json["email"],
        fullName: json["fullName"],
        phone: json["phone"],
        role: json["role"],
        parentId: json["parentId"],
        createdAt: json["createdAt"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "fullName": fullName,
        "phone": phone,
        "role": role,
        "parentId": parentId,
        "createdAt": createdAt,
      };
}

class CreateMultiUserModel {
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;
  final String role;
  final String parentId;
 final String imageUrl;
  CreateMultiUserModel({
    required this.fullName,
    required this.imageUrl,
    required this.email,
    required this.phone,
  required this.password,
    required this.confirmPassword,
    required this.role,
    required this.parentId,
  });

  (bool, String) validate() {
    if (fullName.trim().isEmpty) {
      return (false, 'Please enter full name');
    }

    if (!Validators.isValidEmail(email.trim())) {
      return (false, 'Please enter a valid email');
    }

    if (phone.trim().isEmpty) {
      return (false, 'Please enter phone number');
    }

    if (!Validators.isValidPhone(phone)) {
      return (false, 'Phone number must be at least 10 characters');
    }

    if (role.trim().isEmpty) {
      return (false, 'Please select user role');
    }

    if (parentId.trim().isEmpty) {
      return (false, 'Please select assign under name');
    }

    if (!Validators.isValidPassword(password)) {
      return (false, 'Password must be at least 6 characters');
    }

    if (password != confirmPassword) {
      return (false, 'Passwords do not match');
    }

    return (true, '');
  }
}