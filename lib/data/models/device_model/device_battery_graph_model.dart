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
      final tempValues = <double>[];

      // Parse t1, t2, t3, t4, t5
      for (var key in ['t1', 't2', 't3', 't4', 't5']) {
        final value = _parseDouble(json[key]);
        if (value != null) {
          tempValues.add(value);
        }
      }

      if (tempValues.isEmpty) {
        // Fallback to t_ENV if available
        return _parseDouble(json['t_ENV']);
      }

      final sum = tempValues.fold<double>(0.0, (sum, temp) => sum + temp);
      return sum / tempValues.length;
    }

    return DeviceBatteryGraphModel(
      sn: json['sn'] as String?,
      time: json['time'] as String?,
      avgTemp: calculateAvgTemp(),
      batteryChg: _parseDouble(json['ch_TODAY']),
      batteryDischg: _parseDouble(json['dh_TODAY']),
      power: _parseDouble(json['power_1']),
      soc: _parseDouble(json['soc_1']),
      voltage: _parseDouble(json['v_TOTAL_1']),
      current: _parseDouble(json['i_TOTAL_1']) ?? _parseDouble(json['i_1']),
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
