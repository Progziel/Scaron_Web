import 'package:flutter/material.dart';

class StatesActivityModel {
  final int totalLogsCount;
  final int userActionsCount;
  final int deviceActionsCount;
  final int firmwareCount;
  final int plantActionsCount;
  final int notificationCount;
  final int modbusWriteCount;
  final Percentages percentages;
  final List<ChartData> chartData;

  StatesActivityModel({
    required this.totalLogsCount,
    required this.userActionsCount,
    required this.deviceActionsCount,
    required this.firmwareCount,
    required this.plantActionsCount,
    required this.notificationCount,
    required this.modbusWriteCount,
    required this.percentages,
    required this.chartData,
  });

  factory StatesActivityModel.fromJson(Map<String, dynamic> json) {
    return StatesActivityModel(
      totalLogsCount: json['totalLogsCount'] ?? 0,
      userActionsCount: json['userActionsCount'] ?? 0,
      deviceActionsCount: json['deviceActionsCount'] ?? 0,
      firmwareCount: json['firmwareCount'] ?? 0,
      plantActionsCount: json['plantActionsCount'] ?? 0,
      notificationCount: json['notificationCount'] ?? 0,
      modbusWriteCount: json['modbusWriteCount'] ?? 0,
      percentages: Percentages.fromJson(json['percentages'] ?? {}),
      chartData: (json['chartData'] as List<dynamic>?)
              ?.map((item) => ChartData.fromJson(item))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalLogsCount': totalLogsCount,
      'userActionsCount': userActionsCount,
      'deviceActionsCount': deviceActionsCount,
      'firmwareCount': firmwareCount,
      'plantActionsCount': plantActionsCount,
      'notificationCount': notificationCount,
      'modbusWriteCount': modbusWriteCount,
      'percentages': percentages.toJson(),
      'chartData': chartData.map((item) => item.toJson()).toList(),
    };
  }
}

class Percentages {
  final int userActionsCount;
  final int deviceActionsCount;
  final int firmwareCount;
  final int plantActionsCount;
  final int notificationCount;
  final int modbusWriteCount;

  Percentages({
    required this.userActionsCount,
    required this.deviceActionsCount,
    required this.firmwareCount,
    required this.plantActionsCount,
    required this.notificationCount,
    required this.modbusWriteCount,
  });

  factory Percentages.fromJson(Map<String, dynamic> json) {
    return Percentages(
      userActionsCount: json['userActionsCount'] ?? 0,
      deviceActionsCount: json['deviceActionsCount'] ?? 0,
      firmwareCount: json['firmwareCount'] ?? 0,
      plantActionsCount: json['plantActionsCount'] ?? 0,
      notificationCount: json['notificationCount'] ?? 0,
      modbusWriteCount: json['modbusWriteCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userActionsCount': userActionsCount,
      'deviceActionsCount': deviceActionsCount,
      'firmwareCount': firmwareCount,
      'plantActionsCount': plantActionsCount,
      'notificationCount': notificationCount,
      'modbusWriteCount': modbusWriteCount,
    };
  }
}

class ChartData {
  final String label;
  final int value;
  final int percentage;
  final String color;

  ChartData({
    required this.label,
    required this.value,
    required this.percentage,
    required this.color,
  });

  factory ChartData.fromJson(Map<String, dynamic> json) {
    return ChartData(
      label: json['label'] ?? '',
      value: json['value'] ?? 0,
      percentage: json['percentage'] ?? 0,
      color: json['color'] ?? '#000000',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'value': value,
      'percentage': percentage,
      'color': color,
    };
  }

  // Helper method to convert hex color string to Color
  Color get colorValue {
    String hexColor = color.replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor'; // Add alpha if not present
    }
    return Color(int.parse(hexColor, radix: 16));
  }
}
