class DeviceBatteryDetailModel {
  final List<String> cellVoltages;
  final List<String> temperatures;
  final String? current;
  final String? batteryCurrentLimit;
  final String? chargeTempLimit;
  final String? dischargeTempLimit;
  final String? sn;
  final String? id;
  final String? time;
  final String? fault1;
  final String? fault2;
  final String? fault3;
  final String? fault4;
  final String? fault5;
  final String? fault6;
  final String? capacity;
  final String? soc;
  final String? totalVoltage;
  final String? power;
  final String? cycle;
  final String? chargeToday;
  final String? dischargeToday;
  final String? createdAt;
  final String? mainATotal;
  final String? mainPower;
  final String? mainSoc;
  final String? mainStatus;
  final String? mainVTotal;
  final String? batterySn;
  final String? maxDOD;
  final String? soh;
  final String? protectionStatus;
  final List<String> voltageStates;

  DeviceBatteryDetailModel({
    required this.cellVoltages,
    required this.temperatures,
    this.current,
    this.batteryCurrentLimit,
    this.chargeTempLimit,
    this.dischargeTempLimit,
    this.sn,
    this.id,
    this.time,
    this.fault1,
    this.fault2,
    this.fault3,
    this.fault4,
    this.fault5,
    this.fault6,
    this.capacity,
    this.soc,
    this.totalVoltage,
    this.power,
    this.cycle,
    this.chargeToday,
    this.dischargeToday,
    this.createdAt,
    this.mainATotal,
    this.mainPower,
    this.mainSoc,
    this.mainStatus,
    this.mainVTotal,
    this.batterySn,
    this.maxDOD,
    this.soh,
    this.protectionStatus,
    required this.voltageStates,
  });

  factory DeviceBatteryDetailModel.fromJson(Map<String, dynamic> json) {
    // Attempting to extract generic cell lists if they come as list, or parse keys
    List<String> parsedCells = [];
    List<String> parsedTemps = [];
    List<String> parsedVoltageStates = [];

    for (int i = 1; i <= 16; i++) {
      var cell = json['v_$i'] ??
          json['V_$i'] ??
          json['cell_$i'] ??
          json['cellVoltage$i'] ??
          json['cell$i'];
      if (cell != null) {
        parsedCells.add(cell.toString());
      }
    }
    // If it came as an array
    if (parsedCells.isEmpty && json['cells'] is List) {
      parsedCells = (json['cells'] as List).map((e) => e.toString()).toList();
    }

    for (int i = 1; i <= 6; i++) {
      var temp = json['T$i'] ??
          json['t$i'] ??
          json['t_$i'] ??
          json['temp_$i'] ??
          json['temperature$i'] ??
          json['temp$i'];
      if (temp != null) {
        parsedTemps.add(temp.toString());
      }
    }
    if (parsedTemps.isEmpty && json['temperatures'] is List) {
      parsedTemps =
          (json['temperatures'] as List).map((e) => e.toString()).toList();
    }

    // Extract ambient temp if any
    var ambient = json['T_ENV'] ??
        json['t_ENV'] ??
        json['ambientTemp'] ??
        json['ambient_temp'];
    if (ambient != null && parsedTemps.length <= 5) {
      // usually 5 temps + 1 ambient
      parsedTemps.add(ambient.toString());
    }

    // Extract voltage states
    for (int i = 1; i <= 16; i++) {
      var state = json['V_STATE_$i'] ?? json['v_STATE_$i'];
      if (state != null) {
        parsedVoltageStates.add(state.toString());
      }
    }

    return DeviceBatteryDetailModel(
      cellVoltages: parsedCells,
      temperatures: parsedTemps,
      current: json['A_1']?.toString() ??
          json['a_1']?.toString() ??
          json['m_A_TOTAL_1']?.toString() ??
          json['current']?.toString(),
      batteryCurrentLimit: json['batteryCurrentLimit']?.toString() ??
          json['battery_current_limit']?.toString(),
      chargeTempLimit: json['chargeTempLimit']?.toString() ??
          json['charge_temp_limit']?.toString(),
      dischargeTempLimit: json['dischargeTempLimit']?.toString() ??
          json['discharge_temp_limit']?.toString(),
      sn: json['sn']?.toString() ??
          json['batt_SN']?.toString() ??
          json['serialNumber']?.toString(),
      id: json['id']?.toString(),
      time: json['time']?.toString(),
      fault1: json['FAULT_1']?.toString() ?? json['fault_1']?.toString(),
      fault2: json['FAULT_2']?.toString() ?? json['fault_2']?.toString(),
      fault3: json['FAULT_3']?.toString() ?? json['fault_3']?.toString(),
      fault4: json['FAULT_4']?.toString() ?? json['fault_4']?.toString(),
      fault5: json['FAULT_5']?.toString() ?? json['fault_5']?.toString(),
      fault6: json['FAULT_6']?.toString() ?? json['fault_6']?.toString(),
      capacity: json['CAP_1']?.toString() ?? json['cap_1']?.toString(),
      soc: json['SOC_1']?.toString() ?? json['soc_1']?.toString(),
      totalVoltage:
          json['V_TOTAL_1']?.toString() ?? json['v_TOTAL_1']?.toString(),
      power: json['POWER_1']?.toString() ?? json['power_1']?.toString(),
      cycle: json['CYCLE_1']?.toString() ?? json['cycle_1']?.toString(),
      chargeToday: json['CH_TODAY']?.toString() ?? json['ch_TODAY']?.toString(),
      dischargeToday:
          json['DH_TODAY']?.toString() ?? json['dh_TODAY']?.toString(),
      createdAt: json['CREATE_AT']?.toString() ?? json['create_AT']?.toString(),
      mainATotal: json['m_A_TOTAL_1']?.toString(),
      mainPower: json['m_POWER_1']?.toString(),
      mainSoc: json['m_SOC_1']?.toString(),
      mainStatus: json['m_STATUS_1']?.toString(),
      mainVTotal: json['m_V_TOTAL_1']?.toString(),
      batterySn: json['BATT_SN']?.toString() ?? json['batt_SN']?.toString(),
      maxDOD: json['MAX_DOD']?.toString() ?? json['max_DOD']?.toString(),
      soh: json['SOH_1']?.toString() ?? json['soh_1']?.toString(),
      protectionStatus:
          json['S_PROT_1']?.toString() ?? json['s_PROT_1']?.toString(),
      voltageStates: parsedVoltageStates,
    );
  }
}
