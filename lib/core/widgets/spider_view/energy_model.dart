import 'package:flutter/material.dart';
class EnergyNode {
  final String id;
  final String label;
  final double value;
  final String unit;
  final Color color;
  final IconData icon;
  final String? percentage;
  final bool isActive;
  final List<EnergyNode> children;
  EnergyNode({
    required this.id,
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
    required this.icon,
    this.percentage,
    this.isActive = true,
    this.children = const [],
  });
  EnergyNode copyWith({
    String? id,
    String? label,
    double? value,
    String? unit,
    Color? color,
    IconData? icon,
    String? percentage,
    bool? isActive,
    List<EnergyNode>? children,
  }) {
    return EnergyNode(
      id: id ?? this.id,
      label: label ?? this.label,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      percentage: percentage ?? this.percentage,
      isActive: isActive ?? this.isActive,
      children: children ?? this.children,
    );
  }
  static final root = EnergyNode(
    id: 'U',
    label: 'Utility',
    value: 1200,
    unit: 'kWh',
    color: Colors.green,
    icon: Icons.power,
    children: [
      EnergyNode(
        id: 'C',
        label: 'Consumption',
        value: 900,
        unit: 'kWh',
        color: Colors.red,
        icon: Icons.flash_on,
        percentage: '75%',
        children: [
          EnergyNode(
            id: 'L1',
            label: 'Lighting',
            value: 300,
            unit: 'kWh',
            color: Colors.orange,
            icon: Icons.lightbulb,
          ),
          EnergyNode(
            id: 'A1',
            label: 'Appliances',
            value: 400,
            unit: 'kWh',
            color: Colors.blue,
            icon: Icons.devices,
            children: [
              EnergyNode(
                id: 'TV',
                label: 'Television',
                value: 100,
                unit: 'kWh',
                color: Colors.purple,
                icon: Icons.tv,
              ),
              EnergyNode(
                id: 'FR',
                label: 'Fridge',
                value: 150,
                unit: 'kWh',
                color: Colors.teal,
                icon: Icons.kitchen,
              ),
            ],
          ),
        ],
      ),
      EnergyNode(
        id: 'P',
        label: 'Production',
        value: 500,
        unit: 'kWh',
        color: Colors.green,
        icon: Icons.solar_power,
        percentage: '40%',
        children: [
          EnergyNode(
            id: 'S',
            label: 'Solar',
            value: 300,
            unit: 'kWh',
            color: Colors.yellow,
            icon: Icons.sunny,
          ),
          EnergyNode(
            id: 'W',
            label: 'Wind',
            value: 200,
            unit: 'kWh',
            color: Colors.lightBlue,
            icon: Icons.wind_power,
          ),
        ],
      ),
      EnergyNode(
        id: 'B',
        label: 'Battery',
        value: 200,
        unit: 'kWh',
        color: Colors.deepPurple,
        icon: Icons.battery_charging_full,
      ),
      EnergyNode(
        id: 'G',
        label: 'Grid',
        value: 300,
        unit: 'kWh',
        color: Colors.grey,
        icon: Icons.grid_on,
      ),
    ],
  );
}










