import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mani_cabs/core/theme/app_theme.dart';
import 'package:mani_cabs/core/providers/location_service_provider.dart';
import 'package:mani_cabs/core/services/firestore_service.dart';
import 'package:mani_cabs/features/auth/presentation/auth_notifier.dart';
import 'package:mani_cabs/features/auth/presentation/login_sheet.dart';
import 'package:mani_cabs/features/on_demand/data/repositories/directions_repository_impl.dart';
import 'package:mani_cabs/features/on_demand/domain/utils/fare_calculator.dart';
import 'package:mani_cabs/features/on_demand/domain/models/trip_models.dart' as models;
import 'package:mani_cabs/features/on_demand/domain/models/trip_state.dart';
import 'package:mani_cabs/features/on_demand/presentation/trip_notifier.dart';
import 'package:mani_cabs/features/on_demand/data/repositories/trip_repository_impl.dart';

class BookingPanel extends ConsumerStatefulWidget {
  final Function(List<LatLng> points, LatLng? pickup, LatLng? dropoff)
      onRouteChanged;
  final Function(LatLng? driverLocation) onDriverLocChanged;
  final String? initialPickupName;
  final LatLng? initialPickupLatLng;

  const BookingPanel({
    super.key,
    required this.onRouteChanged,
    required this.onDriverLocChanged,
    this.initialPickupName,
    this.initialPickupLatLng,
  });

  @override
  ConsumerState<BookingPanel> createState() => _BookingPanelState();
}

class _BookingPanelState extends ConsumerState<BookingPanel>
    with SingleTickerProviderStateMixin {
  static const String tripId = 'active_ride_session';

  late TabController _tabController;

  final Map<String, LatLng> _mockLocations = {
    'Central Railway Station': const LatLng(12.9786, 77.5925),
    'Kempegowda Int Airport': const LatLng(13.1986, 77.7066),
    'Manyata Tech Park': const LatLng(13.0451, 77.6268),
    'Indiranagar Club': const LatLng(12.9719, 77.6384),
    'MG Road Metro': const LatLng(12.9756, 77.6099),
    'Electronic City': const LatLng(12.8452, 77.6602),
  };

  String? _pickupName;
  LatLng? _pickupLatLng;
  String? _dropoffName;
  LatLng? _dropoffLatLng;

  bool _isFetchingRoute = false;
  bool _isFetchingPickup = false;
  bool _isFetchingDropoff = false;
  List<LatLng> _routePoints = [];
  double _distanceKm = 0.0;
  double _durationMinutes = 0.0;
  VehicleType _selectedVehicle = VehicleType.sedan;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    if (widget.initialPickupName != null && widget.initialPickupLatLng != null) {
      _pickupName = widget.initialPickupName;
      _pickupLatLng = widget.initialPickupLatLng;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _fetchRoute() async {
    if (_pickupLatLng == null || _dropoffLatLng == null) return;
    setState(() => _isFetchingRoute = true);
    try {
      final route = await ref.read(directionsRepositoryProvider).getRoute(
            _pickupLatLng!,
            _dropoffLatLng!,
          );
      setState(() {
        _routePoints = route.points;
        _distanceKm = route.distanceKm;
        _durationMinutes = route.durationMinutes;
      });
      widget.onRouteChanged(_routePoints, _pickupLatLng, _dropoffLatLng);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not calculate route: $e')),
      );
    } finally {
      setState(() => _isFetchingRoute = false);
    }
  }

  void _startMockBookingLoop() async {
    if (_pickupLatLng == null || _dropoffLatLng == null) return;

    final authStateAsync = ref.read(authStateProvider);
    final user = authStateAsync.value;

    if (user == null) {
      // Prompt login first if user is not authenticated
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (c) => const LoginSheet(),
      );
      return;
    }

    final repo = ref.read(tripRepositoryProvider) as TripRepositoryImpl;
    final firestoreSvc = ref.read(firestoreServiceProvider);

    String? firestoreTripId;
    try {
      firestoreTripId = await firestoreSvc.createTrip(
        riderId: user.uid,
        pickup: {
          'latitude': _pickupLatLng!.latitude,
          'longitude': _pickupLatLng!.longitude,
          'address': _pickupName ?? '',
        },
        dropoff: {
          'latitude': _dropoffLatLng!.latitude,
          'longitude': _dropoffLatLng!.longitude,
          'address': _dropoffName ?? '',
        },
        vehicleType: _selectedVehicle.name,
      );
    } catch (e) {
      debugPrint('Firestore createTrip error: $e');
    }

    repo.emit(
      tripId,
      TripState.searching(
        pickup: models.Location(
          latitude: _pickupLatLng!.latitude,
          longitude: _pickupLatLng!.longitude,
          address: _pickupName,
        ),
        dropoff: models.Location(
          latitude: _dropoffLatLng!.latitude,
          longitude: _dropoffLatLng!.longitude,
          address: _dropoffName,
        ),
      ),
    );

    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    final driver = const models.Driver(
      id: 'driver_ramesh_001',
      name: 'Ramesh Kumar',
      phoneNumber: '+91 94452 10293',
      vehiclePlate: 'TN 07 BQ 4252',
      rating: 4.8,
    );
    final driverLoc = LatLng(
      _pickupLatLng!.latitude + 0.004,
      _pickupLatLng!.longitude + 0.004,
    );
    widget.onDriverLocChanged(driverLoc);

    if (firestoreTripId != null) {
      try {
        await firestoreSvc.assignDriver(firestoreTripId, {
          'id': driver.id,
          'name': driver.name,
          'phoneNumber': driver.phoneNumber,
          'vehiclePlate': driver.vehiclePlate,
          'rating': driver.rating,
        });
      } catch (e) {
        debugPrint('Firestore assignDriver error: $e');
      }
    }

    repo.emit(
      tripId,
      TripState.driverAssigned(
        driver: driver,
        driverLocation: models.Location(
          latitude: driverLoc.latitude,
          longitude: driverLoc.longitude,
        ),
      ),
    );

    await Future.delayed(const Duration(seconds: 4));
    if (!mounted) return;

    if (firestoreTripId != null) {
      try {
        await firestoreSvc.updateTripStatus(firestoreTripId, 'en_route');
      } catch (e) {
        debugPrint('Firestore en_route error: $e');
      }
    }

    repo.emit(
      tripId,
      TripState.enRoute(
        currentDriverLocation: models.Location(
          latitude: _pickupLatLng!.latitude,
          longitude: _pickupLatLng!.longitude,
        ),
      ),
    );
    widget.onDriverLocChanged(_pickupLatLng);

    await Future.delayed(const Duration(seconds: 5));
    if (!mounted) return;

    final fareVal = FareCalculator.calculateFare(
      distanceKm: _distanceKm,
      durationMinutes: _durationMinutes,
      vehicleType: _selectedVehicle,
    );
    final fare = models.Fare(
      baseFare: FareCalculator.baseFares[_selectedVehicle]!,
      distanceFare: _distanceKm * FareCalculator.kmRates[_selectedVehicle]!,
      durationFare:
          _durationMinutes * FareCalculator.minuteRates[_selectedVehicle]!,
      surgeMultiplier: 1.0,
      totalFare: fareVal,
    );

    if (firestoreTripId != null) {
      try {
        await firestoreSvc.completeTripWithFare(firestoreTripId, {
          'baseFare': fare.baseFare,
          'distanceFare': fare.distanceFare,
          'durationFare': fare.durationFare,
          'totalFare': fare.totalFare,
          'surgeMultiplier': fare.surgeMultiplier,
        });
      } catch (e) {
        debugPrint('Firestore completeTripWithFare error: $e');
      }
    }

    repo.emit(tripId, TripState.completed(receipt: fare));
    widget.onDriverLocChanged(null);
  }

  void _resetBooking() {
    setState(() {
      _pickupName = null;
      _pickupLatLng = null;
      _dropoffName = null;
      _dropoffLatLng = null;
      _routePoints = [];
      _distanceKm = 0.0;
      _durationMinutes = 0.0;
    });
    final repo = ref.read(tripRepositoryProvider) as TripRepositoryImpl;
    repo.emit(tripId, const TripState.idle());
    widget.onRouteChanged([], null, null);
    widget.onDriverLocChanged(null);
  }

  // ── BUILD ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final tripStateAsync = ref.watch(tripNotifierProvider(tripId));
    final tripState = tripStateAsync.value ?? const TripState.idle();

    return Container(
      constraints: const BoxConstraints(maxWidth: 420),
      color: AppTheme.backgroundColor,
      child: Column(
        children: [
          // ── Top Bar ──────────────────────────────────────────────────────
          _buildTopBar(),
          // ── State Content ────────────────────────────────────────────────
          Expanded(
            child: tripState.map(
              idle: (_) => _buildIdleContent(),
              searching: (_) => _buildSearchingState(),
              driverAssigned: (d) => _buildDriverAssignedState(d),
              enRoute: (e) => _buildEnRouteState(e),
              completed: (c) => _buildCompletedState(c),
            ),
          ),
        ],
      ),
    );
  }

  // ── TOP BAR ───────────────────────────────────────────────────────────────

  Widget _buildTopBar() {
    return Container(
      color: AppTheme.cardColor,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo Row
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.local_taxi, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'Mani Cabs',
                style: TextStyle(
                  color: AppTheme.textPrimaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const Spacer(),
              _buildAuthProfileWidget(),
            ],
          ),
          const SizedBox(height: 12),
          // Tabs — Ride Now / Schedule / Rental
          TabBar(
            controller: _tabController,
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: AppTheme.textSecondaryColor,
            indicatorColor: AppTheme.primaryColor,
            indicatorWeight: 2.5,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            unselectedLabelStyle: const TextStyle(fontSize: 13),
            tabs: const [
              Tab(text: 'Ride Now'),
              Tab(text: 'Schedule'),
              Tab(text: 'Rental'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAuthProfileWidget() {
    final authStateAsync = ref.watch(authStateProvider);

    return authStateAsync.when(
      data: (user) {
        if (user != null) {
          final phone = user.phoneNumber ?? 'Rider';
          return PopupMenuButton<String>(
            onSelected: (val) {
              if (val == 'logout') {
                ref.read(phoneAuthNotifierProvider.notifier).signOut();
              }
            },
            offset: const Offset(0, 42),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.dividerColor),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.account_circle, size: 16, color: AppTheme.primaryColor),
                  const SizedBox(width: 6),
                  Text(
                    phone.length > 13 ? '${phone.substring(0, 13)}...' : phone,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimaryColor,
                    ),
                  ),
                  const Icon(Icons.arrow_drop_down, size: 16, color: AppTheme.textSecondaryColor),
                ],
              ),
            ),
            itemBuilder: (ctx) => [
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: AppTheme.errorColor, size: 18),
                    SizedBox(width: 8),
                    Text('Logout', style: TextStyle(color: AppTheme.errorColor)),
                  ],
                ),
              ),
            ],
          );
        }

        return OutlinedButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (c) => const LoginSheet(),
            );
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: AppTheme.primaryColor,
            side: const BorderSide(color: AppTheme.primaryColor),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            minimumSize: Size.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text('Login', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
        );
      },
      error: (_, _stackTrace) => const SizedBox.shrink(),
      loading: () => const SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppTheme.primaryColor,
        ),
      ),
    );
  }

  // ── IDLE: MAIN BOOKING UI ─────────────────────────────────────────────────

  Widget _buildIdleContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Location Input Card
          _buildLocationCard(),
          const SizedBox(height: 8),
          // Route info + vehicle selection
          if (_isFetchingRoute) _buildShimmerLoading(),
          if (!_isFetchingRoute && _routePoints.isNotEmpty) ...[
            _buildRouteInfoBanner(),
            const SizedBox(height: 8),
            _buildVehicleList(),
          ],
          if (!_isFetchingRoute && _routePoints.isEmpty) _buildWhereToHint(),
        ],
      ),
    );
  }

  // ── LOCATION INPUT CARD (Ola-style FROM/TO with connected dots) ───────────

  Widget _buildLocationCard() {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(18),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Pickup row
          _buildLocationRow(
            isPickup: true,
            name: _pickupName,
            hint: 'Enter pickup location',
            isFetching: _isFetchingPickup,
          ),
          // Divider with swap button
          _buildSwapDivider(),
          // Dropoff row
          _buildLocationRow(
            isPickup: false,
            name: _dropoffName,
            hint: 'Where to?',
            isFetching: _isFetchingDropoff,
          ),
        ],
      ),
    );
  }

  Widget _buildLocationRow({
    required bool isPickup,
    required String? name,
    required String hint,
    required bool isFetching,
  }) {
    final dot = isPickup ? AppTheme.pickupDotColor : AppTheme.dropoffDotColor;
    final icon = isPickup ? Icons.radio_button_checked : Icons.location_on;

    return InkWell(
      borderRadius: BorderRadius.vertical(
        top: isPickup ? const Radius.circular(12) : Radius.zero,
        bottom: isPickup ? Radius.zero : const Radius.circular(12),
      ),
      onTap: () => _showLocationPicker(isPickup: isPickup),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: dot, size: 18),
            const SizedBox(width: 12),
            Expanded(
              child: isFetching
                  ? Row(
                      children: [
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Getting location...',
                          style: TextStyle(
                            color: AppTheme.textHintColor,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      name ?? hint,
                      style: TextStyle(
                        color: name != null
                            ? AppTheme.textPrimaryColor
                            : AppTheme.textHintColor,
                        fontSize: 14,
                        fontWeight: name != null ? FontWeight.w500 : FontWeight.normal,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
            if (name != null)
              GestureDetector(
                onTap: () => setState(() {
                  if (isPickup) {
                    _pickupName = null;
                    _pickupLatLng = null;
                  } else {
                    _dropoffName = null;
                    _dropoffLatLng = null;
                  }
                  _routePoints = [];
                  widget.onRouteChanged([], null, null);
                }),
                child: const Icon(Icons.close, size: 16, color: AppTheme.textSecondaryColor),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwapDivider() {
    return Row(
      children: [
        const SizedBox(width: 46),
        Expanded(
          child: Container(height: 1, color: AppTheme.dividerColor),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              final tmpName = _pickupName;
              final tmpLatLng = _pickupLatLng;
              _pickupName = _dropoffName;
              _pickupLatLng = _dropoffLatLng;
              _dropoffName = tmpName;
              _dropoffLatLng = tmpLatLng;
            });
            _fetchRoute();
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.dividerColor),
              shape: BoxShape.circle,
              color: AppTheme.cardColor,
            ),
            child: const Icon(Icons.swap_vert, size: 16, color: AppTheme.textSecondaryColor),
          ),
        ),
      ],
    );
  }

  // ── LOCATION PICKER BOTTOM SHEET ──────────────────────────────────────────

  void _showLocationPicker({required bool isPickup}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _LocationPickerSheet(
        isPickup: isPickup,
        mockLocations: _mockLocations,
        onCurrentLocation: () async {
          Navigator.pop(ctx);
          setState(() {
            if (isPickup) {
              _isFetchingPickup = true;
            } else {
              _isFetchingDropoff = true;
            }
          });
          try {
            final position =
                await ref.read(locationServiceProvider).getCurrentLocation();
            final latLng = LatLng(position.latitude, position.longitude);
            setState(() {
              if (isPickup) {
                _pickupName = 'Current Location';
                _pickupLatLng = latLng;
              } else {
                _dropoffName = 'Current Location';
                _dropoffLatLng = latLng;
              }
            });
            widget.onRouteChanged(_routePoints, _pickupLatLng, _dropoffLatLng);
            _fetchRoute();
          } catch (e) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Location error: $e')),
              );
            }
          } finally {
            if (mounted) {
              setState(() {
                if (isPickup) {
                  _isFetchingPickup = false;
                } else {
                  _isFetchingDropoff = false;
                }
              });
            }
          }
        },
        onSelected: (name, latLng) {
          Navigator.pop(ctx);
          setState(() {
            if (isPickup) {
              _pickupName = name;
              _pickupLatLng = latLng;
            } else {
              _dropoffName = name;
              _dropoffLatLng = latLng;
            }
          });
          widget.onRouteChanged(_routePoints, _pickupLatLng, _dropoffLatLng);
          _fetchRoute();
        },
      ),
    );
  }

  // ── SHIMMER LOADING ───────────────────────────────────────────────────────

  Widget _buildShimmerLoading() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: List.generate(
          3,
          (i) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            height: 72,
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const _ShimmerBox(),
          ),
        ),
      ),
    );
  }

  // ── ROUTE INFO BANNER ─────────────────────────────────────────────────────

  Widget _buildRouteInfoBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withAlpha(15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.primaryColor.withAlpha(40)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _infoChip(Icons.route, '${_distanceKm.toStringAsFixed(1)} km'),
          Container(width: 1, height: 24, color: AppTheme.dividerColor),
          _infoChip(Icons.access_time, '${_durationMinutes.toStringAsFixed(0)} mins'),
        ],
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 16),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: AppTheme.textPrimaryColor,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  // ── VEHICLE LIST (Ola-style cards) ────────────────────────────────────────

  Widget _buildVehicleList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Text(
            'Choose a ride',
            style: TextStyle(
              color: AppTheme.textPrimaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
        _vehicleCard(
          type: VehicleType.sedan,
          label: 'Mini',
          sublabel: 'Affordable, compact rides',
          iconColor: const Color(0xFF4CAF50),
          eta: '4 min',
        ),
        _vehicleCard(
          type: VehicleType.suv,
          label: 'Prime SUV',
          sublabel: 'Spacious SUV for all',
          iconColor: const Color(0xFF2196F3),
          eta: '7 min',
        ),
        _vehicleCard(
          type: VehicleType.luxury,
          label: 'Lux',
          sublabel: 'Premium luxury experience',
          iconColor: const Color(0xFFFF9800),
          eta: '12 min',
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: ElevatedButton(
            onPressed: _startMockBookingLoop,
            child: const Text('Book Mani Cab'),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _vehicleCard({
    required VehicleType type,
    required String label,
    required String sublabel,
    required Color iconColor,
    required String eta,
  }) {
    final fare = FareCalculator.calculateFare(
      distanceKm: _distanceKm,
      durationMinutes: _durationMinutes,
      vehicleType: type,
    );
    final isSelected = _selectedVehicle == type;

    return GestureDetector(
      onTap: () => setState(() => _selectedVehicle = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.dividerColor,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.primaryColor.withAlpha(30),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ]
              : [],
        ),
        child: Row(
          children: [
            // Car icon circle
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: iconColor.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: Icon(
                type == VehicleType.luxury ? Icons.stars : Icons.directions_car,
                color: iconColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            // Name & subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: AppTheme.textPrimaryColor,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    sublabel,
                    style: const TextStyle(
                      color: AppTheme.textSecondaryColor,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            // ETA
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '₹${fare.toStringAsFixed(0)}',
                  style: const TextStyle(
                    color: AppTheme.textPrimaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  eta,
                  style: const TextStyle(
                    color: AppTheme.textSecondaryColor,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            if (isSelected)
              const Padding(
                padding: EdgeInsets.only(left: 8),
                child: Icon(Icons.check_circle, color: AppTheme.primaryColor, size: 20),
              ),
          ],
        ),
      ),
    );
  }

  // ── WHERE TO HINT ─────────────────────────────────────────────────────────

  Widget _buildWhereToHint() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Icon(Icons.map_outlined, size: 48, color: AppTheme.textHintColor),
          const SizedBox(height: 12),
          Text(
            _pickupName == null
                ? 'Tap above to set your pickup'
                : 'Where would you like to go?',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppTheme.textSecondaryColor,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // ── SEARCHING STATE ───────────────────────────────────────────────────────

  Widget _buildSearchingState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: AppTheme.primaryColor, strokeWidth: 3),
            const SizedBox(height: 24),
            const Text(
              'Finding nearby cabs...',
              style: TextStyle(
                color: AppTheme.textPrimaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Connecting you with the best driver',
              style: TextStyle(color: AppTheme.textSecondaryColor, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // ── DRIVER ASSIGNED STATE ─────────────────────────────────────────────────

  Widget _buildDriverAssignedState(dynamic d) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 16),
          // Green status pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withAlpha(20),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle, color: AppTheme.primaryColor, size: 14),
                const SizedBox(width: 6),
                const Text(
                  'Driver Assigned',
                  style: TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Driver avatar
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.surfaceColor,
              border: Border.all(color: AppTheme.primaryColor, width: 2),
            ),
            child: const Icon(Icons.person, color: AppTheme.textSecondaryColor, size: 40),
          ),
          const SizedBox(height: 12),
          Text(
            d.driver.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppTheme.textPrimaryColor,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Color(0xFFFFA000), size: 16),
              const SizedBox(width: 4),
              Text('${d.driver.rating}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 20),
          // Vehicle plate card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.dividerColor),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceColor,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppTheme.dividerColor),
                  ),
                  child: Text(
                    d.driver.vehiclePlate,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      letterSpacing: 2,
                      color: AppTheme.textPrimaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text('Grey Sedan', style: TextStyle(color: AppTheme.textSecondaryColor)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Call driver button
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.call, size: 18),
            label: Text(d.driver.phoneNumber),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.primaryColor,
              side: const BorderSide(color: AppTheme.primaryColor),
              minimumSize: const Size(double.infinity, 48),
            ),
          ),
        ],
      ),
    );
  }

  // ── EN ROUTE STATE ────────────────────────────────────────────────────────

  Widget _buildEnRouteState(dynamic e) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryColor.withAlpha(15),
              ),
              child: const Icon(Icons.directions_car, color: AppTheme.primaryColor, size: 36),
            ),
            const SizedBox(height: 20),
            const Text(
              'You\'re on your way!',
              style: TextStyle(
                color: AppTheme.textPrimaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Sit back and enjoy the ride',
              style: TextStyle(color: AppTheme.textSecondaryColor, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // ── COMPLETED STATE ───────────────────────────────────────────────────────

  Widget _buildCompletedState(dynamic c) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.primaryColor.withAlpha(15),
            ),
            child: const Icon(Icons.check, color: AppTheme.primaryColor, size: 40),
          ),
          const SizedBox(height: 16),
          const Text(
            'Ride Completed!',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: AppTheme.textPrimaryColor,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Thank you for riding with Mani Cabs',
            style: TextStyle(color: AppTheme.textSecondaryColor, fontSize: 13),
          ),
          const SizedBox(height: 24),
          // Fare card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.dividerColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Fare Breakdown',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: AppTheme.textPrimaryColor,
                  ),
                ),
                const Divider(height: 24, color: AppTheme.dividerColor),
                _fareRow('Base Fare', '₹${c.receipt.baseFare.toStringAsFixed(2)}'),
                const SizedBox(height: 10),
                _fareRow('Distance', '₹${c.receipt.distanceFare.toStringAsFixed(2)}'),
                const SizedBox(height: 10),
                _fareRow('Time', '₹${c.receipt.durationFare.toStringAsFixed(2)}'),
                const Divider(height: 24, color: AppTheme.dividerColor),
                _fareRow(
                  'Total Paid',
                  '₹${c.receipt.totalFare.toStringAsFixed(2)}',
                  isTotal: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _resetBooking,
            child: const Text('Book Another Ride'),
          ),
        ],
      ),
    );
  }

  Widget _fareRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isTotal ? AppTheme.textPrimaryColor : AppTheme.textSecondaryColor,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            fontSize: isTotal ? 15 : 13,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: isTotal ? AppTheme.primaryColor : AppTheme.textPrimaryColor,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            fontSize: isTotal ? 17 : 13,
          ),
        ),
      ],
    );
  }
}

// ── LOCATION PICKER BOTTOM SHEET ─────────────────────────────────────────────

class _LocationPickerSheet extends StatelessWidget {
  final bool isPickup;
  final Map<String, LatLng> mockLocations;
  final VoidCallback onCurrentLocation;
  final Function(String name, LatLng latLng) onSelected;

  const _LocationPickerSheet({
    required this.isPickup,
    required this.mockLocations,
    required this.onCurrentLocation,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12, bottom: 16),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              isPickup ? 'Set Pickup Location' : 'Where to?',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: AppTheme.textPrimaryColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Current location option
          ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.my_location, color: AppTheme.primaryColor, size: 20),
            ),
            title: const Text(
              'Current Location',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            subtitle: const Text('Use GPS to auto-detect',
                style: TextStyle(fontSize: 11, color: AppTheme.textSecondaryColor)),
            onTap: onCurrentLocation,
          ),
          const Divider(height: 1, color: AppTheme.dividerColor),
          // Location list
          ...mockLocations.entries.map((e) => ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.location_on_outlined,
                      color: AppTheme.textSecondaryColor, size: 20),
                ),
                title: Text(e.key,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textPrimaryColor)),
                subtitle: Text(
                  '${e.value.latitude.toStringAsFixed(4)}, ${e.value.longitude.toStringAsFixed(4)}',
                  style: const TextStyle(fontSize: 11, color: AppTheme.textSecondaryColor),
                ),
                onTap: () => onSelected(e.key, e.value),
              )),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ── SHIMMER BOX ANIMATION ─────────────────────────────────────────────────────

class _ShimmerBox extends StatefulWidget {
  const _ShimmerBox();

  @override
  State<_ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<_ShimmerBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
    _animation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, child) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            begin: Alignment(_animation.value - 1, 0),
            end: Alignment(_animation.value + 1, 0),
            colors: const [
              Color(0xFFE5E5E5),
              Color(0xFFF2F2F2),
              Color(0xFFE5E5E5),
            ],
          ),
        ),
      ),
    );
  }
}
