class DeviceBatteryGraphModel {
  String? sn;
  String? time;
  double? avgTemp;
  double? batteryChg;
  double? batteryDischg;
  double? power;
  double? soc;
  double? voltage;
  double? current;

  DeviceBatteryGraphModel({
    this.sn,
    this.time,
    this.avgTemp,
    this.batteryChg,
    this.batteryDischg,
    this.power,
    this.soc,
    this.voltage,
    this.current,
  });

  factory DeviceBatteryGraphModel.fromJson(Map<String, dynamic> json) {
    // Calculate average temperature from t1, t2, t3, t4, t5
    double? calculateAvgTemp() {
      // First try the new uppercase AvgTemp field
      final avgTemp = _parseDouble(json['AvgTemp']);
      if (avgTemp != null) return avgTemp;

      final tempValues = <double>[];

      // Parse t1, t2, t3, t4, t5 (lowercase and uppercase)
      for (var key in [
        't1',
        't2',
        't3',
        't4',
        't5',
        'T1',
        'T2',
        'T3',
        'T4',
        'T5'
      ]) {
        final value = _parseDouble(json[key]);
        if (value != null) {
          tempValues.add(value);
        }
      }

      if (tempValues.isEmpty) {
        // Fallback to t_ENV if available
        return _parseDouble(json['t_ENV']) ?? _parseDouble(json['T_ENV']);
      }

      final sum = tempValues.fold<double>(0.0, (sum, temp) => sum + temp);
      return sum / tempValues.length;
    }

    return DeviceBatteryGraphModel(
      sn: json['sn'] as String?,
      time: json['time'] as String? ?? json['date'] as String?,
      avgTemp: calculateAvgTemp(),
      batteryChg: _parseDouble(json['charge']) ??
          _parseDouble(json['Charge']) ??
          _parseDouble(json['ch_TODAY']) ??
          _parseDouble(json['CH_TODAY']),
      batteryDischg: _parseDouble(json['discharge']) ??
          _parseDouble(json['Discharge']) ??
          _parseDouble(json['dh_TODAY']) ??
          _parseDouble(json['DH_TODAY']),
      power: _parseDouble(json['power']) ??
          _parseDouble(json['Power']) ??
          _parseDouble(json['power_1']) ??
          _parseDouble(json['POWER_1']),
      soc: _parseDouble(json['soc']) ??
          _parseDouble(json['SOC']) ??
          _parseDouble(json['soc_1']) ??
          _parseDouble(json['SOC_1']),
      voltage: _parseDouble(json['voltage']) ??
          _parseDouble(json['Voltage']) ??
          _parseDouble(json['v_TOTAL_1']) ??
          _parseDouble(json['V_TOTAL_1']),
      current: _parseDouble(json['current']) ??
          _parseDouble(json['CurrentPower']) ??
          _parseDouble(json['a_1']) ??
          _parseDouble(json['A_1']) ??
          _parseDouble(json['i_TOTAL_1']) ??
          _parseDouble(json['i_1']),
    );
  }

  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    if (value is String) {
      final parsed = double.tryParse(value);
      return parsed;
    }
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      'sn': sn,
      'time': time,
      'avgTemp': avgTemp,
      'batteryChg': batteryChg,
      'batteryDischg': batteryDischg,
      'power': power,
      'soc': soc,
      'voltage': voltage,
      'current': current,
    };
  }
}
