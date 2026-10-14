import 'dart:convert';
import 'dart:developer';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:http/http.dart' as http;

class LocationHelper {
  /// Geocodes an address string to get latitude, longitude, city, state, country.
  /// Uses OpenStreetMap Nominatim with fallback to package:geocoding.
  static Future<Map<String, dynamic>> geocodeAddress(String address) async {
    final trimmed = address.trim();
    if (trimmed.isEmpty) {
      return {
        "address": address,
        "latitude": null,
        "longitude": null,
        "city": null,
        "state": null,
        "country": null,
      };
    }

    double? lat;
    double? lng;
    String? city;
    String? state;
    String? country;

    // 1. Try OpenStreetMap Nominatim
    try {
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(trimmed)}&format=json&addressdetails=1&limit=1',
      );
      final response = await http
          .get(url, headers: {'User-Agent': 'FrankieUkaApp/1.0'})
          .timeout(const Duration(seconds: 4));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        if (data.isNotEmpty) {
          final first = data[0];
          lat = double.tryParse(first['lat']?.toString() ?? '');
          lng = double.tryParse(first['lon']?.toString() ?? '');

          final addr = first['address'];
          if (addr is Map<String, dynamic>) {
            city = addr['city'] ??
                addr['town'] ??
                addr['village'] ??
                addr['suburb'] ??
                addr['county'] ??
                addr['state_district'];
            state = addr['state'];
            country = addr['country'];
          }
          log('📍 [Nominatim] Geocoded "$trimmed" -> lat: $lat, lng: $lng, city: $city, state: $state, country: $country');
        }
      }
    } catch (e) {
      log('⚠️ [Nominatim] geocoding failed: $e');
    }

    // 2. Fallback to package:geocoding if lat/lng still null
    if (lat == null || lng == null) {
      try {
        final locations = await geocoding
            .locationFromAddress(trimmed)
            .timeout(const Duration(seconds: 4));

        if (locations.isNotEmpty) {
          lat = locations.first.latitude;
          lng = locations.first.longitude;

          try {
            final placemarks = await geocoding
                .placemarkFromCoordinates(lat, lng)
                .timeout(const Duration(seconds: 3));
            if (placemarks.isNotEmpty) {
              final p = placemarks.first;
              city ??= p.locality?.isNotEmpty == true
                  ? p.locality
                  : p.subAdministrativeArea;
              state ??= p.administrativeArea;
              country ??= p.country;
            }
          } catch (_) {}
          log('📍 [package:geocoding] Geocoded "$trimmed" -> lat: $lat, lng: $lng');
        }
      } catch (e) {
        log('⚠️ [package:geocoding] geocoding failed: $e');
      }
    }

    return {
      "address": trimmed,
      "latitude": lat,
      "longitude": lng,
      if (city != null && city.isNotEmpty) "city": city,
      if (state != null && state.isNotEmpty) "state": state,
      if (country != null && country.isNotEmpty) "country": country,
    };
  }
}
