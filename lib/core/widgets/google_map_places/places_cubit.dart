// lib/presentation/logic/google_places/google_places_cubit.dart
import 'dart:async';
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../../constants/app_constants.dart';
import '../../utils/app_logger_util.dart';
import 'places_state.dart';

class GooglePlacesCubit extends Cubit<GooglePlacesState> {
  GooglePlacesCubit() : super(GooglePlacesState.initial()) {
    _logApiKeyStatus();
  }

  final String _apiKey = googleMapKey;

  void _logApiKeyStatus() {
    if (_apiKey.isEmpty) {
      AppLogger.error('GOOGLE PLACES API KEY IS EMPTY!');
    } else if (_apiKey == 'your_api_key_here') {
      AppLogger.error('GOOGLE PLACES API KEY NOT SET! Replace placeholder.');
    } else {
      AppLogger.info('Google Places API Key loaded: ${_apiKey.substring(0, 8)}...');
    }
  }

  // Updated: New Places API Autocomplete (POST /v1/places:autocomplete)
 Future<void> searchPlaces(String query) async {
  AppLogger.info('searchPlaces called with query: "$query"');

  if (query.trim().isEmpty) {
    AppLogger.info('Query is empty → clearing predictions');
    emit(state.copyWith(predictions: [], isLoading: false));
    return;
  }

  emit(state.copyWith(isLoading: true, query: query.trim()));

  try {
    final url = Uri.https('places.googleapis.com', '/v1/places:autocomplete');
    final requestBody = {'input': query.trim()};

    final requestJson = jsonEncode(requestBody);
    AppLogger.info('POST Request URL: $url');
    AppLogger.info('POST Request Body: $requestJson');

    final res = await http
        .post(
          url,
          headers: {
            'Content-Type': 'application/json',
            'X-Goog-Api-Key': _apiKey,
          },
          body: requestJson,
        )
        .timeout(const Duration(seconds: 10));

    AppLogger.info('Response Status: ${res.statusCode}');
    AppLogger.info('Response Body: ${res.body}');

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);

      // NEW API: No "status" field — just check if "suggestions" exists
      final List<dynamic> suggestions = (json['suggestions'] as List?) ?? [];
      AppLogger.info('Found ${suggestions.length} suggestions');

      final predictions = suggestions
          .map((e) {
            final placePrediction = e['placePrediction'] as Map<String, dynamic>?;
            final placeId = placePrediction?['placeId'] as String?;
            final textMap = placePrediction?['text'] as Map<String, dynamic>?;
            final description = textMap?['text'] as String? ?? 'Unknown';

            AppLogger.info('Suggestion: $description (ID: $placeId)');
            return Prediction(
              placeId: placeId ?? '',
              description: description,
            );
          })
          .where((p) => p.placeId.isNotEmpty)
          .toList();

      emit(state.copyWith(predictions: predictions, isLoading: false));
      AppLogger.info('Emitted ${predictions.length} predictions');
    } else {
      AppLogger.error('HTTP ${res.statusCode}: ${res.body}');
      emit(state.copyWith(isLoading: false, predictions: []));
    }
  } on http.ClientException catch (e) {
    AppLogger.error('Network error: $e');
    emit(state.copyWith(isLoading: false, predictions: []));
  } on TimeoutException catch (_) {
    AppLogger.error('Request timed out');
    emit(state.copyWith(isLoading: false, predictions: []));
  } catch (e, stack) {
    AppLogger.error('Unexpected error in searchPlaces: $e',);
    emit(state.copyWith(isLoading: false, predictions: []));
  }
}

  // Place Details & Time Zone (Legacy – still supported)
Future<void> selectPlace(
  String placeId,
  Function(String address, double lat, double lng, String timezone, String region) callback,
) async {
  AppLogger.info('selectPlace called with placeId: $placeId');

  if (placeId.isEmpty) {
    AppLogger.error('placeId is empty!');
    return;
  }

  emit(state.copyWith(isLoading: true));

  try {
    // === 1. NEW Place Details API ===
    final detailUrl = Uri.https('places.googleapis.com', '/v1/places/$placeId');
    AppLogger.info('Fetching place details: $detailUrl');

    final detailRes = await http.get(
      detailUrl,
      headers: {
        'X-Goog-Api-Key': _apiKey,
        'X-Goog-FieldMask': 'displayName,formattedAddress,location,addressComponents',
      },
    ).timeout(const Duration(seconds: 10));

    AppLogger.info('Place Details Status: ${detailRes.statusCode}');
    AppLogger.info('Place Details Body: ${detailRes.body}');

    if (detailRes.statusCode != 200) {
      AppLogger.error('Place Details failed: ${detailRes.statusCode}');
      throw Exception('HTTP ${detailRes.statusCode}');
    }

    final detailJson = jsonDecode(detailRes.body);
    final address = detailJson['formattedAddress'] ?? 'Unknown Address';
    final lat = detailJson['location']?['latitude'] as double?;
    final lng = detailJson['location']?['longitude'] as double?;

    if (lat == null || lng == null) {
      AppLogger.error('Lat/Lng missing in response');
      throw Exception('Missing coordinates');
    }

    AppLogger.info('Address: $address');
    AppLogger.info('Lat: $lat, Lng: $lng');

    // === 2. Extract Region ===
    String region = 'Unknown Region';
    final components = detailJson['addressComponents'] as List<dynamic>? ?? [];
    for (var comp in components) {
      final types = (comp['types'] as List<dynamic>?)?.cast<String>() ?? [];
      if (types.contains('administrative_area_level_1')) {
        region = comp['longName']?.toString() ?? region;
        break;
      } else if (region == 'Unknown Region' && types.contains('locality')) {
        region = comp['longName']?.toString() ?? region;
      }
    }

    // === 3. Time Zone (Legacy – still works) ===
    String timezone = 'Asia/Karachi';
    try {
      final timestamp = (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString();
      final tzUrl = Uri.https('maps.googleapis.com', '/maps/api/timezone/json', {
        'location': '$lat,$lng',
        'timestamp': timestamp,
        'key': _apiKey,
      });

      final tzRes = await http.get(tzUrl).timeout(const Duration(seconds: 8));
      if (tzRes.statusCode == 200) {
        final tzJson = jsonDecode(tzRes.body);
        if (tzJson['status'] == 'OK') {
          timezone = tzJson['timeZoneId'] ?? timezone;
        }
      }
    } catch (e) {
      AppLogger.info('Timezone fetch failed: $e');
    }

    // === 4. Callback ===
    AppLogger.info('SELECTED: $address | $lat, $lng | $timezone | $region');
    callback(address, lat, lng, timezone, region);
  } catch (e, stack) {
    AppLogger.error('Error in selectPlace: $e',);
  } finally {
    emit(state.copyWith(isLoading: false, predictions: []));
  }
}

  void clear() {
    AppLogger.info('clear() called');
    emit(GooglePlacesState.initial());
  }

  Future<void> close() {
    AppLogger.info('GooglePlacesCubit closed');
    return super.close();
  }
}