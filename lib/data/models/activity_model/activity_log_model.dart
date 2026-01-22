import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:elios_app/data/models/paginate/paginate.dart';

ActivityLogResponse activityLogResponseFromJson(String str) =>
    ActivityLogResponse.fromJson(json.decode(str));

String activityLogResponseToJson(ActivityLogResponse data) =>
    json.encode(data.toJson());

class ActivityLogViewModel {
  ScrollController scrollController;
  bool isScrolling;
  bool isLoading;
  Paginate<ActivityLogModel> logs;

  ActivityLogViewModel({
    this.isScrolling = false,
    this.isLoading = false,
    ScrollController? scrollController,
    Paginate<ActivityLogModel>? logs,
  })  : logs = Paginate<ActivityLogModel>.empty(),
        scrollController = ScrollController();
}

class ActivityLogModel {
  String? id;
  String? action;
  String? description;
  DateTime? createdAt;
  String? userId;
  String? email;
  String? fullName;
  String? role;
  String? imageUrl;

  ActivityLogModel({
    this.id,
    this.action,
    this.description,
    this.createdAt,
    this.userId,
    this.email,
    this.fullName,
    this.role,
    this.imageUrl,
  });

  factory ActivityLogModel.fromJson(Map<String, dynamic> json) =>
      ActivityLogModel(
        id: json["id"],
        action: json["action"],
        description: json["description"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        userId: json["userId"],
        email: json["email"],
        fullName: json["fullName"],
        role: json["role"],
        imageUrl: json["imageUrl"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "action": action,
        "description": description,
        "createdAt": createdAt?.toIso8601String(),
        "userId": userId,
        "email": email,
        "fullName": fullName,
        "role": role,
        "imageUrl": imageUrl,
      };

  @override
  String toString() => description ?? "";
}

class ActivityLogResponse {
  String status;
  String message;
  List<ActivityLogModel> data;
  int? currentPage;
  int? pageSize;
  int? total;
  int? totalPages;

  ActivityLogResponse({
    required this.status,
    required this.message,
    required this.data,
    this.currentPage,
    this.pageSize,
    this.total,
    this.totalPages,
  });

  factory ActivityLogResponse.fromJson(Map<String, dynamic> json) =>
      ActivityLogResponse(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<ActivityLogModel>.from(
                json["data"]!.map((x) => ActivityLogModel.fromJson(x))),
        currentPage: json["currentPage"],
        pageSize: json["pageSize"],
        total: json["total"],
        totalPages: json["totalPages"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "currentPage": currentPage,
        "pageSize": pageSize,
        "total": total,
        "totalPages": totalPages,
      };
}
