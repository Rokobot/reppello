import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/location_service.dart';

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});

final userLocationProvider = FutureProvider<Map<String, String>>((ref) async {
  final service = ref.watch(locationServiceProvider);
  return service.getLocation();
});
