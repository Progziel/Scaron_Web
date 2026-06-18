import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../paginate/paginate.dart';

class PlantViewModel {
  ScrollController scrollController;
  bool isScrolling;
  bool isLoading;
  Paginate<PlantApiModel> plants;

  PlantViewModel({
    this.isScrolling = false,
    this.isLoading = false,
    ScrollController? scrollController,
    Paginate<PlantApiModel>? plants,
  })  : plants = Paginate<PlantApiModel>.empty(),
        scrollController = ScrollController();
}

class PlantApiModel {
  String? id;
  String? plantProfile;
  String? name;
  String? todayYield;
  String? totalYield;
  String? capacity;
  String? address;
  num? currentPower;
  String? status;
  String? autoID;
  String? customerEmail;
  String? customerName;
  File? imageFile;

  PlantApiModel({
    this.id,
    this.plantProfile,
    this.name,
    this.todayYield,
    this.totalYield,
    this.capacity,
    this.address,
    this.currentPower,
    this.status,
    this.autoID,
    this.customerEmail,
    this.customerName,
    this.imageFile,
  });

  factory PlantApiModel.fromJson(Map<String, dynamic> json) {
    num? _toNum(dynamic val) {
      if (val == null) return null;
      if (val is num) return val;
      if (val is String) return num.tryParse(val);
      return null;
    }

    return PlantApiModel(
      id: json["id"],
      plantProfile: json["plantProfile"],
      name: json["name"],
      // todayYield: _toNum(json["todayYield"]),
      // totalYield: _toNum(json["totalYield"]),
      // capacity: _toNum(json["capacity"]),
      todayYield: json["todayYield"],
      totalYield: json["totalYield"],
      capacity: json["capacity"],
      address: json["address"],
      currentPower: _toNum(json["currentPower"]),
      status: json["status"],
      autoID: json["AutoID"],
      customerEmail: json["CustomerEmail"],
      customerName: json["customerName"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "plantProfile": plantProfile,
        "name": name,
        "todayYield": todayYield,
        "totalYield": totalYield,
        "capacity": capacity,
        "address": address,
        "currentPower": currentPower,
        "status": status,
      };

  Future<Map<String, dynamic>> toUpdateJson() async {
    MultipartFile? profileImageFile;
    if (imageFile != null) {
      profileImageFile = await MultipartFile.fromFile(
        imageFile!.path,
        filename: imageFile!.path.split('/').last,
      );
    }
    return {
      "plantProfile": profileImageFile,
      "name": name,
      "id": id,
      "todayYield": todayYield,
      "totalYield": totalYield,
      "capacity": capacity,
      "address": address,
      "currentPower": currentPower,
      "status": status,
    };
  }

  @override
  String toString() => status ?? "";
}

class PlantOverviewArgs {
  final String autoId;
  final String email;
  final String plantName;
  final String sign;
  final String plantId;

  PlantOverviewArgs({
    required this.autoId,
    required this.email,
    required this.plantName,
    required this.sign,
    required this.plantId,
  });
}
