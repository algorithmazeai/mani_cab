import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mani_cabs/core/theme/app_theme.dart';
import 'package:mani_cabs/core/providers/location_service_provider.dart';
import 'package:mani_cabs/features/on_demand/presentation/map_controller_provider.dart';

class RouteMap extends ConsumerStatefulWidget {
  final LatLng? pickupLocation;
  final LatLng? dropoffLocation;
  final LatLng? driverLocation;
  final List<LatLng> routePoints;
  /// When provided (from startup location grant), the map initialises
  /// centred on the user's real position instead of the Bangalore default.
  final LatLng? initialUserLocation;

  const RouteMap({
    super.key,
    this.pickupLocation,
    this.dropoffLocation,
    this.driverLocation,
    required this.routePoints,
    this.initialUserLocation,
  });

  @override
  ConsumerState<RouteMap> createState() => _RouteMapState();
}

class _RouteMapState extends ConsumerState<RouteMap> {
  static const LatLng _defaultCenter = LatLng(12.9716, 77.5946); // Bangalore fallback

  CameraPosition get _initialCamera => CameraPosition(
        target: widget.initialUserLocation ?? _defaultCenter,
        zoom: widget.initialUserLocation != null ? 14.0 : 12.0,
      );

  @override
  void didUpdateWidget(covariant RouteMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    // Automatically trigger viewport update when coordinates change
    _updateCameraViewport();
  }

  void _updateCameraViewport() {
    final List<LatLng> activeCoords = [];
    if (widget.pickupLocation != null) activeCoords.add(widget.pickupLocation!);
    if (widget.dropoffLocation != null) activeCoords.add(widget.dropoffLocation!);
    if (widget.driverLocation != null) activeCoords.add(widget.driverLocation!);

    if (activeCoords.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(mapControllerProvider.notifier).fitBounds(
              activeCoords,
              padding: 80.0,
            );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Set<Marker> markers = {};

    if (widget.pickupLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('pickup'),
          position: widget.pickupLocation!,
          infoWindow: const InfoWindow(title: 'Pickup Point'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet),
        ),
      );
    }

    if (widget.dropoffLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('dropoff'),
          position: widget.dropoffLocation!,
          infoWindow: const InfoWindow(title: 'Dropoff Point'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
        ),
      );
    }

    if (widget.driverLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('driver'),
          position: widget.driverLocation!,
          infoWindow: const InfoWindow(title: 'Driver Location'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueYellow),
        ),
      );
    }

    final Set<Polyline> polylines = {};
    if (widget.routePoints.isNotEmpty) {
      polylines.add(
        Polyline(
          polylineId: const PolylineId('route_path'),
          points: widget.routePoints,
          color: AppTheme.primaryColor,
          width: 5,
        ),
      );
    }

    return Stack(
      children: [
        GoogleMap(
          initialCameraPosition: _initialCamera,
          myLocationButtonEnabled: false,
          zoomControlsEnabled: false,
          markers: markers,
          polylines: polylines,
          onMapCreated: (controller) {
            ref.read(mapControllerProvider.notifier).setController(controller);
            
            // Initial viewport fitting
            _updateCameraViewport();
          },
        ),
        Positioned(
          bottom: 24,
          right: 24,
          child: FloatingActionButton(
            mini: true,
            backgroundColor: AppTheme.cardColor,
            foregroundColor: AppTheme.primaryColor,
            onPressed: () async {
              try {
                final position = await ref.read(locationServiceProvider).getCurrentLocation();
                final currentLatLng = LatLng(position.latitude, position.longitude);
                ref.read(mapControllerProvider.notifier).fitBounds([currentLatLng]);
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Could not locate device: $e')),
                  );
                }
              }
            },
            child: const Icon(Icons.my_location),
          ),
        ),
      ],
    );
  }
}
