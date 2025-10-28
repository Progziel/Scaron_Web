
import 'package:flutter/material.dart';
import '../paginate/paginate.dart';

class NotificationViewModel {
  ScrollController scrollController;
  bool isScrolling;
  bool isLoading;
  Paginate<Notification> notifications;

  NotificationViewModel({
    this.isScrolling = false,
    this.isLoading = false,
    ScrollController? scrollController,
    Paginate<Notification>? notifications,
  })  : notifications = Paginate<Notification>.empty(),
        scrollController = ScrollController();
}
// Updated NotificationModel with imageUrl
class NotificationModel {
  String? id;
  String? userId;
  String? title;
  String? message;
  DateTime? createdAt;
  String? imageUrl;

  NotificationModel({
    this.id,
    this.userId,
    this.title,
    this.message,
    this.createdAt,
    this.imageUrl,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
      id: json["id"],
      userId: json["userId"],
      title: json["title"],
      message: json["message"],
      createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
      imageUrl: json["imageUrl"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "userId": userId,
    "title": title,
    "message": message,
    "createdAt": createdAt?.toIso8601String(),
    "imageUrl": imageUrl,
  };
}