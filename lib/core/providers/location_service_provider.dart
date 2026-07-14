import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'location_service_provider.g.dart';

class LocationService {
  /// Verifies and requests permission for device location access.
  Future<bool> handlePermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  /// Exposes a stream of device locations.
  Stream<Position> get locationStream {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Updates only if user moves 10 meters
      ),
    );
  }

  /// Returns the current device location.
  /// Throws an exception if permissions are denied.
  Future<Position> getCurrentLocation() async {
    final hasPermission = await handlePermission();
    if (!hasPermission) {
      throw Exception('Location permission not granted or location services disabled.');
    }
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}

@Riverpod(keepAlive: true)
LocationService locationService(Ref ref) {
  return LocationService();
}
