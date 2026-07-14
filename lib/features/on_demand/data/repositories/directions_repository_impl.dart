import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mani_cabs/core/network/dio_provider.dart';
import 'package:mani_cabs/features/on_demand/domain/models/route_info.dart';
import 'package:mani_cabs/features/on_demand/domain/repositories/directions_repository.dart';
import 'package:mani_cabs/features/on_demand/domain/utils/polyline_decoder.dart';

part 'directions_repository_impl.g.dart';

class DirectionsRepositoryImpl implements DirectionsRepository {
  final Dio _dio;
  final String _apiKey;

  DirectionsRepositoryImpl(this._dio, {String apiKey = 'AIzaSyCZteOT0kbATFzXNAGV9kXNH-BLlh1UEj0'})
      : _apiKey = apiKey;

  @override
  Future<RouteInfo> getRoute(LatLng origin, LatLng destination) async {
    // If the API key is not configured, fallback to mock route immediately.
    if (_apiKey.isEmpty || _apiKey == 'YOUR_GOOGLE_MAPS_API_KEY') {
      return _generateMockRoute(origin, destination);
    }

    try {
      final response = await _dio.get(
        'https://maps.googleapis.com/maps/api/directions/json',
        queryParameters: {
          'origin': '${origin.latitude},${origin.longitude}',
          'destination': '${destination.latitude},${destination.longitude}',
          'key': _apiKey,
        },
      );

      if (response.data['status'] == 'OK') {
        final route = response.data['routes'][0];
        final leg = route['legs'][0];
        
        final encodedPolyline = route['overview_polyline']['points'] as String;
        final points = PolylineDecoder.decode(encodedPolyline);
        
        final distanceMeters = leg['distance']['value'] as num;
        final durationSeconds = leg['duration']['value'] as num;

        return RouteInfo(
          points: points,
          distanceKm: distanceMeters / 1000.0,
          durationMinutes: durationSeconds / 60.0,
        );
      } else {
        // Fallback to mock route if Google API returns an error status
        return _generateMockRoute(origin, destination);
      }
    } catch (_) {
      // Fallback to mock route on connection failure
      return _generateMockRoute(origin, destination);
    }
  }

  RouteInfo _generateMockRoute(LatLng origin, LatLng destination) {
    // Calculate distance in meters using Geolocator
    final distanceMeters = Geolocator.distanceBetween(
      origin.latitude,
      origin.longitude,
      destination.latitude,
      destination.longitude,
    );
    final distanceKm = distanceMeters / 1000.0;

    // Estimate duration at an average speed of 40 km/h
    final durationMinutes = distanceKm / (40.0 / 60.0);

    // Create an interpolated path with origin, midpoint, and destination
    final midPoint = LatLng(
      (origin.latitude + destination.latitude) / 2.0,
      (origin.longitude + destination.longitude) / 2.0,
    );

    return RouteInfo(
      points: [origin, midPoint, destination],
      distanceKm: distanceKm,
      durationMinutes: durationMinutes,
    );
  }
}

@Riverpod(keepAlive: true)
DirectionsRepository directionsRepository(Ref ref) {
  final dioClient = ref.watch(dioProvider);
  return DirectionsRepositoryImpl(dioClient);
}
