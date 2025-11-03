
import '../../../../data/models/alerts_model/alert_model.dart';


class PlantAlertsState {
  final bool isLoading;
  final List<AlertModel> alerts;
  final String? error;

  const PlantAlertsState({
    this.isLoading = false,
    this.alerts = const [],
    this.error,
  });

  PlantAlertsState copyWith({
    bool? isLoading,
    List<AlertModel>? alerts,
    String? error,
  }) {
    return PlantAlertsState(
      isLoading: isLoading ?? this.isLoading,
      alerts: alerts ?? this.alerts,
      error: error ?? this.error,
    );
  }
}
