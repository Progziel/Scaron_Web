import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import 'app_logger_util.dart';

/// Utility class for reverse geocoding (converting lat/long to address)
class GeocodingUtil {
  GeocodingUtil._();

  static final String _apiKey = googleMapKey;

  /// Convert latitude and longitude to a formatted address
  /// Returns the address string or null if conversion fails
  static Future<String?> reverseGeocode(double? lat, double? lng) async {
    if (lat == null || lng == null) {
      return null;
    }

    try {
      // Using Google Geocoding API
      final url = Uri.https('maps.googleapis.com', '/maps/api/geocode/json', {
        'latlng': '$lat,$lng',
        'key': _apiKey,
      });

      AppLogger.info('Reverse geocoding request: $lat, $lng');

      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);

        if (json['status'] == 'OK' && json['results'] != null && json['results'].isNotEmpty) {
          final formattedAddress = json['results'][0]['formatted_address'] as String?;
          AppLogger.info('Reverse geocoding success: $formattedAddress');
          return formattedAddress;
        } else {
          AppLogger.warning('Reverse geocoding failed: ${json['status']}');
          return null;
        }
      } else {
        AppLogger.error('Reverse geocoding HTTP error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      AppLogger.error('Reverse geocoding exception: $e');
      return null;
    }
  }

  /// Convert latitude and longitude strings to address
  /// Returns the address string or the original coordinates if conversion fails
  static Future<String> reverseGeocodeFromStrings(String? latStr, String? lngStr) async {
    if (latStr == null || lngStr == null || latStr.isEmpty || lngStr.isEmpty) {
      return 'N/A';
    }

    try {
      final lat = double.tryParse(latStr);
      final lng = double.tryParse(lngStr);

      if (lat == null || lng == null) {
        return '$latStr, $lngStr';
      }

      final address = await reverseGeocode(lat, lng);
      return address ?? '$latStr, $lngStr';
    } catch (e) {
      AppLogger.error('Error parsing coordinates: $e');
      return '$latStr, $lngStr';
    }
  }

  /// Convert latitude and longitude doubles to address
  /// Returns the address string or the original coordinates if conversion fails
  static Future<String> reverseGeocodeFromDoubles(double? lat, double? lng) async {
    if (lat == null || lng == null) {
      return 'N/A';
    }

    try {
      final address = await reverseGeocode(lat, lng);
      return address ?? '$lat, $lng';
    } catch (e) {
      AppLogger.error('Error reverse geocoding: $e');
      return '$lat, $lng';
    }
  }
}
