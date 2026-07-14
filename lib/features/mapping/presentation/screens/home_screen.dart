import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mani_cabs/core/providers/location_service_provider.dart';
import 'package:mani_cabs/features/mapping/presentation/widgets/route_map.dart';
import 'package:mani_cabs/features/mapping/presentation/widgets/booking_panel.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  LatLng? _pickup;
  LatLng? _dropoff;
  LatLng? _driver;
  List<LatLng> _routePoints = [];

  // Pre-filled pickup from device location (set on launch)
  String? _initialPickupName;
  LatLng? _initialPickupLatLng;

  bool _locationRequested = false;

  @override
  void initState() {
    super.initState();
    // Ask for location permission as soon as the widget is first built,
    // exactly like the Ola Cabs app.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _requestLocationOnStartup();
    });
  }

  Future<void> _requestLocationOnStartup() async {
    if (_locationRequested) return;
    _locationRequested = true;

    try {
      final locationSvc = ref.read(locationServiceProvider);
      final position = await locationSvc.getCurrentLocation();

      if (!mounted) return;

      final latLng = LatLng(position.latitude, position.longitude);
      setState(() {
        _initialPickupLatLng = latLng;
        _initialPickupName = 'Current Location';
        _pickup = latLng;
      });
    } catch (_) {
      // Permission denied or service disabled — silently ignore.
      // User can still pick a location manually.
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 768;

    if (isDesktop) {
      // ── Desktop: Left Sidebar + Right Full Map ──────────────────────────
      return Scaffold(
        body: Row(
          children: [
            BookingPanel(
              initialPickupName: _initialPickupName,
              initialPickupLatLng: _initialPickupLatLng,
              onRouteChanged: (points, pickup, dropoff) {
                setState(() {
                  _routePoints = points;
                  _pickup = pickup;
                  _dropoff = dropoff;
                });
              },
              onDriverLocChanged: (driverLoc) {
                setState(() {
                  _driver = driverLoc;
                });
              },
            ),
            const VerticalDivider(width: 1, color: Color(0xFF334155)),
            Expanded(
              child: RouteMap(
                pickupLocation: _pickup,
                dropoffLocation: _dropoff,
                driverLocation: _driver,
                routePoints: _routePoints,
                initialUserLocation: _initialPickupLatLng,
              ),
            ),
          ],
        ),
      );
    } else {
      // ── Mobile: Full Map + Bottom Sheet Overlay ─────────────────────────
      return Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: RouteMap(
                pickupLocation: _pickup,
                dropoffLocation: _dropoff,
                driverLocation: _driver,
                routePoints: _routePoints,
                initialUserLocation: _initialPickupLatLng,
              ),
            ),

            // Bottom Sheet styled Booking Panel
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                constraints: const BoxConstraints(maxHeight: 450),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black54,
                      blurRadius: 10,
                      offset: Offset(0, -3),
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  child: BookingPanel(
                    initialPickupName: _initialPickupName,
                    initialPickupLatLng: _initialPickupLatLng,
                    onRouteChanged: (points, pickup, dropoff) {
                      setState(() {
                        _routePoints = points;
                        _pickup = pickup;
                        _dropoff = dropoff;
                      });
                    },
                    onDriverLocChanged: (driverLoc) {
                      setState(() {
                        _driver = driverLoc;
                      });
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
