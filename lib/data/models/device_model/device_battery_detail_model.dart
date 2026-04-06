class DeviceBatteryDetailModel {
  final List<String> cellVoltages;
  final List<String> temperatures;
  final String? current;
  final String? batteryCurrentLimit;
  final String? chargeTempLimit;
  final String? dischargeTempLimit;
  final String? sn;

  DeviceBatteryDetailModel({
    required this.cellVoltages,
    required this.temperatures,
    this.current,
    this.batteryCurrentLimit,
    this.chargeTempLimit,
    this.dischargeTempLimit,
    this.sn,
  });

  factory DeviceBatteryDetailModel.fromJson(Map<String, dynamic> json) {
    // Attempting to extract generic cell lists if they come as list, or parse keys
    List<String> parsedCells = [];
    List<String> parsedTemps = [];

    for (int i = 1; i <= 16; i++) {
        var cell = json['v_$i'] ?? json['cell_$i'] ?? json['cellVoltage$i'] ?? json['cell$i'];
        if (cell != null) {
            parsedCells.add(cell.toString());
        }
    }
    // If it came as an array
    if (parsedCells.isEmpty && json['cells'] is List) {
       parsedCells = (json['cells'] as List).map((e) => e.toString()).toList();
    }

    for (int i = 1; i <= 6; i++) {
        var temp = json['t$i'] ?? json['t_$i'] ?? json['temp_$i'] ?? json['temperature$i'] ?? json['temp$i'];
        if (temp != null) {
            parsedTemps.add(temp.toString());
        }
    }
    if (parsedTemps.isEmpty && json['temperatures'] is List) {
       parsedTemps = (json['temperatures'] as List).map((e) => e.toString()).toList();
    }
    
    // Extract ambient temp if any
    var ambient = json['t_ENV'] ?? json['ambientTemp'] ?? json['ambient_temp'];
    if (ambient != null && parsedTemps.length <= 5) { // usually 5 temps + 1 ambient
       parsedTemps.add(ambient.toString());
    }

    return DeviceBatteryDetailModel(
      cellVoltages: parsedCells,
      temperatures: parsedTemps,
      current: json['a_1']?.toString() ?? json['m_A_TOTAL_1']?.toString() ?? json['current']?.toString(),
      batteryCurrentLimit: json['batteryCurrentLimit']?.toString() ?? json['battery_current_limit']?.toString(),
      chargeTempLimit: json['chargeTempLimit']?.toString() ?? json['charge_temp_limit']?.toString(),
      dischargeTempLimit: json['dischargeTempLimit']?.toString() ?? json['discharge_temp_limit']?.toString(),
      sn: json['sn']?.toString() ?? json['batt_SN']?.toString() ?? json['serialNumber']?.toString(),
    );
  }
}
