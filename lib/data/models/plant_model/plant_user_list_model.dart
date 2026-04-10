import 'dart:convert';

PlantUserListModel plantUserListModelFromJson(String str) =>
    PlantUserListModel.fromJson(json.decode(str));
String plantUserListModelToJson(PlantUserListModel data) =>
    json.encode(data.toJson());

class PlantUserListModel {
  String? status;
  String? message;
  List<PlantListModel>? data;
  PlantUserListModel({
    this.status,
    this.message,
    this.data,
  });
  factory PlantUserListModel.fromJson(Map<String, dynamic> json) =>
      PlantUserListModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<PlantListModel>.from(
                json["data"]!.map((x) => PlantListModel.fromJson(x))),
      );
  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PlantListModel {
  String? id;
  String? email;
  String? fullName;
  String? role;
  PlantListModel({
    this.id,
    this.email,
    this.fullName,
    this.role,
  });
  factory PlantListModel.fromJson(Map<String, dynamic> json) => PlantListModel(
        id: json["id"],
        email: json["email"],
        fullName: json["fullName"],
        role: json["role"],
      );
  Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "fullName": fullName,
        "role": role,
      };
}
