import 'package:intl/intl.dart';

class DeviceReportModel {
  final String? inTime;
  final int? day;
  final int? month;
  final double production;
  final double powerGrid;
  final double powerBattery;
  final double powerToGrid;
  final double powerFromGrid;
  final double powerToBattery;
  final double powerFromBattery;
  final double epsload;
  final double couple;
  final double consumedDirectly;
  final double consumption;
  final double soc;
  final String? sn;

  DeviceReportModel({
    this.inTime,
    this.day,
    this.month,
    required this.production,
    required this.powerGrid,
    required this.powerBattery,
    required this.powerToGrid,
    required this.powerFromGrid,
    required this.powerToBattery,
    required this.powerFromBattery,
    required this.epsload,
    required this.couple,
    required this.consumedDirectly,
    required this.consumption,
    required this.soc,
    this.sn,
  });

  factory DeviceReportModel.fromJson(Map<String, dynamic> json, String type) {
    return DeviceReportModel(
      inTime: json['inTime'] as String?,
      day: json['day'] is int ? json['day'] as int : int.tryParse(json['day']?.toString() ?? ''),
      month: json['month'] is int ? json['month'] as int : int.tryParse(json['month']?.toString() ?? ''),
      production: _toDouble(json['Production'] ?? json['production']),
      powerGrid: _toDouble(json['powerGrid']),
      powerBattery: _toDouble(json['powerBattery']),
      powerToGrid: _toDouble(json['powerToGrid']),
      powerFromGrid: _toDouble(json['powerFromGrid']),
      powerToBattery: _toDouble(json['powerToBattery']),
      powerFromBattery: _toDouble(json['powerFromBattery']),
      epsload: _toDouble(json['epsload']),
      couple: _toDouble(json['couple']),
      consumedDirectly: _toDouble(json['ConsumedDirectly']),
      consumption: _toDouble(json['Consumption']),
      soc: _toDouble(json['SOC']),
      sn: json['sn'] as String?,
    );
  }

  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      final parsed = double.tryParse(value);
      if (parsed != null) return parsed;
    }
    return 0.0;
  }

  String get periodLabel {
    if (day != null) {
      return day.toString();
    }
    if (month != null) {
      try {
        return DateFormat.MMM().format(DateTime(0, month!));
      } catch (_) {
        return month.toString();
      }
    }
    return inTime ?? '-';
  }

  Map<String, dynamic> toJson() {
    return {
      'inTime': inTime,
      'day': day,
      'month': month,
      'Production': production,
      'powerGrid': powerGrid,
      'powerBattery': powerBattery,
      'powerToGrid': powerToGrid,
      'powerFromGrid': powerFromGrid,
      'powerToBattery': powerToBattery,
      'powerFromBattery': powerFromBattery,
      'epsload': epsload,
      'couple': couple,
      'ConsumedDirectly': consumedDirectly,
      'Consumption': consumption,
      'SOC': soc,
      'sn': sn,
    };
  }

  @override
  String toString() {
    return 'DeviceReportModel(inTime: $inTime, day: $day, month: $month, production: $production, powerGrid: $powerGrid, powerToGrid: $powerToGrid, powerToBattery: $powerToBattery, soc: $soc, sn: $sn)';
  }
}

