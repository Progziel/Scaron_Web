

class Prediction {
  final String placeId;
  final String description;
  Prediction({required this.placeId, required this.description});
}

class GooglePlacesState {
  final List<Prediction> predictions;
  final bool isLoading;
  final String query;

  GooglePlacesState({
    required this.predictions,
    required this.isLoading,
    required this.query,
  });

  factory GooglePlacesState.initial() => GooglePlacesState(
        predictions: [],
        isLoading: false,
        query: '',
      );

  GooglePlacesState copyWith({
    List<Prediction>? predictions,
    bool? isLoading,
    String? query,
  }) {
    return GooglePlacesState(
      predictions: predictions ?? this.predictions,
      isLoading: isLoading ?? this.isLoading,
      query: query ?? this.query,
    );
  }
}