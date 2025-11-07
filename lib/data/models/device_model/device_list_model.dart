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
    currentPower: json["currentPower"],
    autoId: json["AutoID"],
    status: json["status"],
    goodsId: json["GoodsID"],
    modelName: json["ModelName"],
    goodsName: json["GoodsName"],
    todayYield: json["todayYield"],
    totalYield: json["totalYield"],
    generationTime: json["generationTime"],
    dataTime: json["DataTime"],
    capacity: json["capacity"],
    deviceType: json["deviceType"],
    customerEmail: json["customerEmail"],
    customerName: json["customerName"],
    address: json["address"],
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