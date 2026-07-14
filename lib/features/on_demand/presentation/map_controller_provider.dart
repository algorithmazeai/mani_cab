import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'map_controller_provider.g.dart';

@riverpod
class MapController extends _$MapController {
  @override
  GoogleMapController? build() {
    ref.onDispose(() {
      state?.dispose();
    });
    return null;
  }

  /// Registers the GoogleMapController.
  void setController(GoogleMapController controller) {
    state = controller;
  }

  /// Fit the map viewport to contain all specified coordinates with padding.
  Future<void> fitBounds(List<LatLng> coordinates, {double padding = 50.0}) async {
    final controller = state;
    if (controller == null || coordinates.isEmpty) return;

    if (coordinates.length == 1) {
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(coordinates.first, 15.0),
      );
      return;
    }

    double? minLat, maxLat, minLng, maxLng;
    for (final coord in coordinates) {
      if (minLat == null || coord.latitude < minLat) minLat = coord.latitude;
      if (maxLat == null || coord.latitude > maxLat) maxLat = coord.latitude;
      if (minLng == null || coord.longitude < minLng) minLng = coord.longitude;
      if (maxLng == null || coord.longitude > maxLng) maxLng = coord.longitude;
    }

    final bounds = LatLngBounds(
      southwest: LatLng(minLat!, minLng!),
      northeast: LatLng(maxLat!, maxLng!),
    );

    await controller.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, padding),
    );
  }

  /// Interpolate viewport to fit both the rider and driver locations smoothly.
  Future<void> updateViewportForLocations(LatLng rider, LatLng driver, {double padding = 80.0}) async {
    await fitBounds([rider, driver], padding: padding);
  }
}
