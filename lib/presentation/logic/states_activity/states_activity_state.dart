import 'package:elios_app/data/models/states_activity_model.dart';

class StatesActivityState {
  final bool isLoading;
  final String? errorMessage;
  final StatesActivityModel? statesActivityData;

  StatesActivityState({
    this.isLoading = false,
    this.errorMessage,
    this.statesActivityData,
  });

  StatesActivityState copyWith({
    bool? isLoading,
    String? errorMessage,
    StatesActivityModel? statesActivityData,
  }) {
    return StatesActivityState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      statesActivityData: statesActivityData ?? this.statesActivityData,
    );
  }

  static StatesActivityState initial() => StatesActivityState();
}
