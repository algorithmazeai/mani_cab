import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mani_cabs/features/on_demand/domain/utils/polyline_decoder.dart';
import 'package:mani_cabs/features/on_demand/domain/utils/fare_calculator.dart';
import 'package:mani_cabs/features/on_demand/data/repositories/directions_repository_impl.dart';
import 'package:dio/dio.dart';

void main() {
  group('PolylineDecoder Tests', () {
    test('Decodes valid Google Maps polyline string correctly', () {
      // Known polyline for coordinates: (38.5, -120.2), (40.7, -120.95), (43.252, -126.453)
      // Polyline encoding: _p~iF~ps|U_c@oG_c@oG
      const polyline = '_p~iF~ps|U_c@oG_c@oG';
      final points = PolylineDecoder.decode(polyline);

      expect(points.length, equals(3));
      // First point
      expect(points[0].latitude, closeTo(38.5, 0.0001));
      expect(points[0].longitude, closeTo(-120.2, 0.0001));
      // Second point
      expect(points[1].latitude, closeTo(38.50576, 0.0001));
      expect(points[1].longitude, closeTo(-120.19864, 0.0001));
      // Third point
      expect(points[2].latitude, closeTo(38.51152, 0.0001));
      expect(points[2].longitude, closeTo(-120.19728, 0.0001));
    });
  });

  group('FareCalculator Tests', () {
    test('Calculates sedan fare correctly without surge', () {
      // Base: 40.0, KmRate: 12.0, MinuteRate: 2.0
      // 40.0 + (10.0 * 12.0) + (15.0 * 2.0) = 40.0 + 120.0 + 30.0 = 190.0
      final fare = FareCalculator.calculateFare(
        distanceKm: 10.0,
        durationMinutes: 15.0,
        vehicleType: VehicleType.sedan,
      );
      expect(fare, equals(190.0));
    });

    test('Calculates sedan fare correctly with surge multiplier', () {
      // Base: 40.0, KmRate: 12.0, MinuteRate: 2.0
      // (40.0 + (10.0 * 12.0) + (15.0 * 2.0)) * 1.5 = 190.0 * 1.5 = 285.0
      final fare = FareCalculator.calculateFare(
        distanceKm: 10.0,
        durationMinutes: 15.0,
        vehicleType: VehicleType.sedan,
        surgeMultiplier: 1.5,
      );
      expect(fare, equals(285.0));
    });

    test('Calculates SUV fare correctly', () {
      // Base: 60.0, KmRate: 18.0, MinuteRate: 3.0
      // 60.0 + (15.0 * 18.0) + (20.0 * 3.0) = 60.0 + 270.0 + 60.0 = 390.0
      final fare = FareCalculator.calculateFare(
        distanceKm: 15.0,
        durationMinutes: 20.0,
        vehicleType: VehicleType.suv,
      );
      expect(fare, equals(390.0));
    });

    test('Calculates Luxury fare correctly', () {
      // Base: 100.0, KmRate: 25.0, MinuteRate: 4.0
      // 100.0 + (5.0 * 25.0) + (10.0 * 4.0) = 100.0 + 125.0 + 40.0 = 265.0
      final fare = FareCalculator.calculateFare(
        distanceKm: 5.0,
        durationMinutes: 10.0,
        vehicleType: VehicleType.luxury,
      );
      expect(fare, equals(265.0));
    });
  });

  group('DirectionsRepository Fallback Router Tests', () {
    test('Invokes mock router fallback when API key is empty/placeholder', () async {
      final dio = Dio();
      final repository = DirectionsRepositoryImpl(dio, apiKey: 'YOUR_GOOGLE_MAPS_API_KEY');

      const origin = LatLng(12.9716, 77.5946);
      const destination = LatLng(12.9279, 77.6271);

      final routeInfo = await repository.getRoute(origin, destination);

      // Verify that mock interpolation generated origin, midpoint, and destination
      expect(routeInfo.points.length, equals(3));
      expect(routeInfo.points.first, equals(origin));
      expect(routeInfo.points.last, equals(destination));

      // Verify distance is calculated and non-zero
      expect(routeInfo.distanceKm, greaterThan(0.0));
      expect(routeInfo.durationMinutes, greaterThan(0.0));
    });
  });
}
