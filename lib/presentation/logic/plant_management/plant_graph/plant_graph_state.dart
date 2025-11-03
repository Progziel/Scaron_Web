

import '../../../../data/models/plant_model/plant_over_view_graph_model.dart';

abstract class PlantGraphState {
  const PlantGraphState();

  @override
  bool operator ==(Object other) => identical(this, other) || other is PlantGraphState && runtimeType == other.runtimeType;

  @override
  int get hashCode => runtimeType.hashCode;
}

class PlantOverviewInitial extends PlantGraphState {
  const PlantOverviewInitial();

  @override
  bool operator ==(Object other) => identical(this, other) || other is PlantOverviewInitial;

  @override
  int get hashCode => runtimeType.hashCode;
}

class PlantOverviewLoading extends PlantGraphState {
  const PlantOverviewLoading();

  @override
  bool operator ==(Object other) => identical(this, other) || other is PlantOverviewLoading;

  @override
  int get hashCode => runtimeType.hashCode;
}

class PlantOverviewLoaded extends PlantGraphState {
  final List<PlantOverviewGraphModel> data;
  final Map<String, double> totals;
  final String selectedTimePeriod;
  final String selectedDate;

  const PlantOverviewLoaded({
    required this.data,
    required this.totals,
    required this.selectedTimePeriod,
    required this.selectedDate,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlantOverviewLoaded &&
          runtimeType == other.runtimeType &&
          _listEquals(data, other.data) &&
          _mapEquals(totals, other.totals) &&
          selectedTimePeriod == other.selectedTimePeriod &&
          selectedDate == other.selectedDate;

  @override
  int get hashCode =>
      data.hashCode ^ totals.hashCode ^ selectedTimePeriod.hashCode ^ selectedDate.hashCode;

  bool _listEquals(List<PlantOverviewGraphModel> a, List<PlantOverviewGraphModel> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i].type != b[i].type || !_listDateEquals(a[i].date, b[i].date)) {
        return false;
      }
    }
    return true;
  }

  bool _listDateEquals(List<PlantOverviewGraphDate>? a, List<PlantOverviewGraphDate>? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null || a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i].inDate != b[i].inDate || a[i].pac != b[i].pac) {
        return false;
      }
    }
    return true;
  }

  bool _mapEquals(Map<String, double> a, Map<String, double> b) {
    if (a.length != b.length) return false;
    for (var key in a.keys) {
      if (!b.containsKey(key) || a[key] != b[key]) {
        return false;
      }
    }
    return true;
  }
}

class PlantOverviewError extends PlantGraphState {
  final String message;

  const PlantOverviewError(this.message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlantOverviewError &&
          runtimeType == other.runtimeType &&
          message == other.message;

  @override
  int get hashCode => message.hashCode;
}