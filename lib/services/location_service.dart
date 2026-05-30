import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocationService {
  static const String _keyCity = 'cached_city';
  static const String _keyCountry = 'cached_country';

  Future<Map<String, String>> getLocation() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedCity = prefs.getString(_keyCity);
    final cachedCountry = prefs.getString(_keyCountry);

    // If we have cached location, return it immediately so UI is loaded instantly
    if (cachedCity != null && cachedCountry != null) {
      // Trigger background update to keep it fresh
      _updateLocationInBackground(prefs);
      return {'city': cachedCity, 'country': cachedCountry};
    }

    return await _fetchLocation(prefs);
  }

  Future<void> _updateLocationInBackground(SharedPreferences prefs) async {
    try {
      await _fetchLocation(prefs);
    } catch (_) {}
  }

  Future<Map<String, String>> _fetchLocation(SharedPreferences prefs) async {
    try {
      // 1. Try GPS Location via Geolocator
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }

        if (permission == LocationPermission.whileInUse ||
            permission == LocationPermission.always) {
          final position = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.low,
              timeLimit: Duration(seconds: 4),
            ),
          );
          
          // Reverse geocode via OpenStreetMap Nominatim API
          final client = HttpClient();
          client.userAgent = 'RepelloApp/1.0';
          final url = Uri.parse(
              'https://nominatim.openstreetmap.org/reverse?format=json&lat=${position.latitude}&lon=${position.longitude}&zoom=10');
          final request = await client.getUrl(url);
          final response = await request.close();
          if (response.statusCode == 200) {
            final body = await response.transform(utf8.decoder).join();
            final data = json.decode(body);
            final address = data['address'] as Map<String, dynamic>?;
            if (address != null) {
              final city = address['city'] as String? ??
                  address['town'] as String? ??
                  address['village'] as String? ??
                  address['county'] as String? ??
                  'Baku';
              final country = address['country'] as String? ?? 'Azerbaijan';

              await prefs.setString(_keyCity, city);
              await prefs.setString(_keyCountry, country);
              return {'city': city, 'country': country};
            }
          }
        }
      }
    } catch (e) {
      debugPrint('GPS Geolocator failed, falling back to Geo-IP: $e');
    }

    // 2. Fallback to Geo-IP API
    try {
      final client = HttpClient();
      final url = Uri.parse('https://ipapi.co/json/');
      final request = await client.getUrl(url);
      final response = await request.close();
      if (response.statusCode == 200) {
        final body = await response.transform(utf8.decoder).join();
        final data = json.decode(body);
        final city = data['city'] as String? ?? 'Baku';
        final country = data['country_name'] as String? ?? 'Azerbaijan';

        await prefs.setString(_keyCity, city);
        await prefs.setString(_keyCountry, country);
        return {'city': city, 'country': country};
      }
    } catch (e) {
      debugPrint('Geo-IP api fail, fallback to secondary: $e');
    }

    // 3. Secondary Geo-IP fallback
    try {
      final client = HttpClient();
      final url = Uri.parse('https://ip-api.com/json/');
      final request = await client.getUrl(url);
      final response = await request.close();
      if (response.statusCode == 200) {
        final body = await response.transform(utf8.decoder).join();
        final data = json.decode(body);
        final city = data['city'] as String? ?? 'Baku';
        final country = data['country_name'] as String? ?? 'Azerbaijan';

        await prefs.setString(_keyCity, city);
        await prefs.setString(_keyCountry, country);
        return {'city': city, 'country': country};
      }
    } catch (e) {
      debugPrint('All location strategies failed: $e');
    }

    return {'city': 'Baku', 'country': 'Azerbaijan'};
  }
}
