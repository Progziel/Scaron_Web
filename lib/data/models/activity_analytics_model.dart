class ActivityAnalyticsModel {
  final String period;
  final List<ActivityDataPoint> data;
  final int total;

  ActivityAnalyticsModel({
    required this.period,
    required this.data,
    required this.total,
  });

  factory ActivityAnalyticsModel.fromJson(Map<String, dynamic> json) {
    return ActivityAnalyticsModel(
      period: json['period'] ?? '',
      total: json['total'] ?? 0,
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => ActivityDataPoint.fromJson(item))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'period': period,
      'total': total,
      'data': data.map((item) => item.toJson()).toList(),
    };
  }
}

class ActivityDataPoint {
  final String label;
  final int count;

  ActivityDataPoint({
    required this.label,
    required this.count,
  });

  factory ActivityDataPoint.fromJson(Map<String, dynamic> json) {
    return ActivityDataPoint(
      label: json['label'] ?? '',
      count: json['count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'count': count,
    };
  }
}
