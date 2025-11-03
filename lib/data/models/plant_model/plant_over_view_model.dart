
class PlantOverViewModel {
  double? powerGeneration;
  double? revenue;
  double? todayGeneration;
  double? kwp;
  String? unit;
  String? installationDate;
  Weather? weather;

  PlantOverViewModel({
    this.powerGeneration,
    this.revenue,
    this.todayGeneration,
    this.kwp,
    this.unit,
    this.installationDate,
    this.weather,
  });

  factory PlantOverViewModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return PlantOverViewModel();
    return PlantOverViewModel(
      powerGeneration: (json['powerGeneration'] as num?)?.toDouble(),
      revenue: (json['revenue'] as num?)?.toDouble(),
      todayGeneration: (json['todayGeneration'] as num?)?.toDouble(),
      kwp: (json['kwp'] as num?)?.toDouble(),
      unit: json['unit'] as String?,
      installationDate: json['installationDate'] as String?,
      weather:
          json['weather'] != null ? Weather.fromJson(json['weather']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'powerGeneration': powerGeneration,
        'revenue': revenue,
        'todayGeneration': todayGeneration,
        'kwp': kwp,
        'unit': unit,
        'installationDate': installationDate,
        'weather': weather?.toJson(),
      };
}

class Weather {
  double? temperature;
  int? weatherCode;
  String? weatherDescription;
  int? humidity;
  double? windSpeed;
  int? windDirection;
  double? precipitation;
  int? cloudCover;
  double? uvIndex;

  Weather({
    this.temperature,
    this.weatherCode,
    this.weatherDescription,
    this.humidity,
    this.windSpeed,
    this.windDirection,
    this.precipitation,
    this.cloudCover,
    this.uvIndex,
  });

  factory Weather.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Weather();
    return Weather(
      temperature: (json['temperature'] as num?)?.toDouble(),
      weatherCode: json['weatherCode'] as int?,
      weatherDescription: json['weatherDescription'] as String?,
      humidity: json['humidity'] as int?,
      windSpeed: (json['windSpeed'] as num?)?.toDouble(),
      windDirection: json['windDirection'] as int?,
      precipitation: (json['precipitation'] as num?)?.toDouble(),
      cloudCover: json['cloudCover'] as int?,
      uvIndex: (json['uvIndex'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'temperature': temperature,
        'weatherCode': weatherCode,
        'weatherDescription': weatherDescription,
        'humidity': humidity,
        'windSpeed': windSpeed,
        'windDirection': windDirection,
        'precipitation': precipitation,
        'cloudCover': cloudCover,
        'uvIndex': uvIndex,
      };
}
