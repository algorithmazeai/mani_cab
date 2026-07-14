import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'route_info.freezed.dart';

@freezed
class RouteInfo with _$RouteInfo {
  const factory RouteInfo({
    required List<LatLng> points,
    required double distanceKm,
    required double durationMinutes,
  }) = _RouteInfo;
}
