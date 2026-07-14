import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mani_cabs/features/on_demand/domain/models/route_info.dart';

abstract class DirectionsRepository {
  /// Fetches route coordinates, distance, and duration between origin and destination.
  Future<RouteInfo> getRoute(LatLng origin, LatLng destination);
}
