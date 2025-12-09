// Updated DeviceListModel (fixed typo: plants -> devices)

import 'package:flutter/material.dart';
import 'package:elios_app/data/models/paginate/paginate.dart';

class DeviceListModel {
  ScrollController? scrollController; // Nullable to allow const init
  bool isScrolling;
  bool isLoading;
  Paginate<Device> devices;

  DeviceListModel({
    this.isScrolling = false,
    this.isLoading = false,
    this.scrollController, // No default; null allowed
    Paginate<Device>? paginateDevices,
  }) : devices = paginateDevices ?? Paginate<Device>.empty();

  // Factory for empty instance (non-const due to ScrollController)
  factory DeviceListModel.empty() {
    final model = DeviceListModel(
      isScrolling: false,
      isLoading: false,
      paginateDevices: Paginate<Device>.empty(),
    );
    model.scrollController = ScrollController();
    return model;
  }
}
// Updated Device Model (as provided, no changes needed)
class Device {
  int? currentPower;
  String? autoId;
  String? status;
  String? goodsId;
  String? modelName;
  String? goodsName;
  int? todayYield;
  int? totalYield;
  String? generationTime;
  String? dataTime;
  int? capacity;
  String? deviceType;
  String? customerEmail;
  String? customerName;
  String? address;


  Device({
    this.currentPower,
    this.autoId,
    this.status,
    this.goodsId,
    this.modelName,
    this.goodsName,
    this.todayYield,
    this.totalYield,
    this.generationTime,
    this.dataTime,
    this.capacity,
    this.deviceType,
    this.customerEmail,
    this.customerName,
    this.address,
  });

  factory Device.fromJson(Map<String, dynamic> json) => Device(
    currentPower: json["currentPower"] is int ? json["currentPower"] : (json["currentPower"] is String ? int.tryParse(json["currentPower"]) : null),
    autoId: json["AutoID"]?.toString(),
    status: json["status"]?.toString(),
    goodsId: json["GoodsID"]?.toString(),
    modelName: json["ModelName"]?.toString(),
    goodsName: json["GoodsName"]?.toString(),
    todayYield: json["todayYield"] is int ? json["todayYield"] : (json["todayYield"] is String ? int.tryParse(json["todayYield"]) : null),
    totalYield: json["totalYield"] is int ? json["totalYield"] : (json["totalYield"] is String ? int.tryParse(json["totalYield"]) : null),
    generationTime: json["generationTime"]?.toString(), // Convert int to String if needed
    dataTime: json["DataTime"]?.toString(),
    capacity: json["capacity"] is int ? json["capacity"] : (json["capacity"] is String ? int.tryParse(json["capacity"]) : null),
    deviceType: json["deviceType"]?.toString(),
    customerEmail: json["customerEmail"]?.toString(),
    customerName: json["customerName"]?.toString(),
    address: json["address"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "currentPower": currentPower,
    "AutoID": autoId,
    "status": status,
    "GoodsID": goodsId,
    "ModelName": modelName,
    "GoodsName": goodsName,
    "todayYield": todayYield,
    "totalYield": totalYield,
    "generationTime": generationTime,
    "DataTime": dataTime,
    "capacity": capacity,
    "deviceType": deviceType,
  };
}