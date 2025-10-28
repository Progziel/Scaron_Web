class BusinessModel {
  int id;
  int userId;
  String businessName;
  String businessRegNo;
  String whatsAppNo;
  String intro;
  String address;
  String city;
  String status;
  String? reason;
  DateTime? createdAt;

  BusinessModel({
    this.id = 0,
    this.userId = 0,
    this.address = "",
    this.businessName = "",
    this.businessRegNo = "",
    this.city = "",
    this.intro = "",
    this.whatsAppNo = "",
    this.status = "",
    this.reason,
    this.createdAt,
  });

  factory BusinessModel.fromJson(Map<String, dynamic> json) {
    return BusinessModel(
      id: json["id"] ?? 0,
      userId: json["userId"] ?? 0,
      businessName: json["business_name"] ?? "",
      businessRegNo: json["business_regNo"] ?? "",
      whatsAppNo: json["whatsAppNo"] ?? "",
      intro: json["intro"] ?? "",
      city: json["city"] ?? "",
      address: json["address"] ?? "",
      status: json["status"] ?? "",
      reason: json["reason"],
      createdAt: json["created_at"] != null
          ? DateTime.tryParse(json["created_at"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "userId": userId,
      "business_name": businessName,
      "business_regNo": businessRegNo,
      "whatsAppNo": whatsAppNo,
      "intro": intro,
      "city": city,
      "address": address,
      "status": status,
      "reason": reason,
      "created_at": createdAt?.toIso8601String(),
    };
  }
}
