import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mani_cabs/features/on_demand/domain/models/trip_models.dart';
import 'package:mani_cabs/features/on_demand/domain/models/trip_state.dart';
import 'package:mani_cabs/features/on_demand/data/repositories/trip_repository_impl.dart';
import 'package:mani_cabs/features/on_demand/presentation/trip_notifier.dart';

void main() {
  group('TripState Machine & TripNotifier Tests', () {
    late ProviderContainer container;
    late TripRepositoryImpl tripRepo;
    const tripId = 'test_trip_123';

    final testPickup = const Location(latitude: 12.9716, longitude: 77.5946, address: 'Pickup Address');
    final testDropoff = const Location(latitude: 12.9279, longitude: 77.6271, address: 'Dropoff Address');
    final testDriver = const Driver(id: 'driver_1', name: 'John Doe', phoneNumber: '1234567890', vehiclePlate: 'KA01AB1234', rating: 4.8);
    final testDriverLoc = const Location(latitude: 12.95, longitude: 77.60);
    final testFare = const Fare(baseFare: 50.0, distanceFare: 100.0, durationFare: 20.0, surgeMultiplier: 1.0, totalFare: 170.0);

    setUp(() {
      tripRepo = TripRepositoryImpl();
      container = ProviderContainer(
        overrides: [
          tripRepositoryProvider.overrideWithValue(tripRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Initial state is idle', () async {
      final state = await container.read(tripNotifierProvider(tripId).future);
      expect(state, const TripState.idle());
    });

    test('Valid transition from idle to searching works', () async {
      await container.read(tripNotifierProvider(tripId).future);
      final notifier = container.read(tripNotifierProvider(tripId).notifier);
      
      notifier.updateState(TripState.searching(pickup: testPickup, dropoff: testDropoff));
      
      expect(
        container.read(tripNotifierProvider(tripId)).value,
        TripState.searching(pickup: testPickup, dropoff: testDropoff),
      );
    });

    test('Invalid transition from idle to enRoute throws StateError', () async {
      await container.read(tripNotifierProvider(tripId).future);
      final notifier = container.read(tripNotifierProvider(tripId).notifier);
      
      expect(
        () => notifier.updateState(TripState.enRoute(currentDriverLocation: testDriverLoc)),
        throwsA(isA<StateError>()),
      );
    });

    test('Stream emissions of valid transitions are handled correctly', () async {
      // Access provider and wait for initialization
      await container.read(tripNotifierProvider(tripId).future);
      
      // Idle -> Searching
      tripRepo.emit(tripId, TripState.searching(pickup: testPickup, dropoff: testDropoff));
      await Future.delayed(Duration.zero);
      expect(
        container.read(tripNotifierProvider(tripId)).value,
        TripState.searching(pickup: testPickup, dropoff: testDropoff),
      );

      // Searching -> DriverAssigned
      tripRepo.emit(tripId, TripState.driverAssigned(driver: testDriver, driverLocation: testDriverLoc));
      await Future.delayed(Duration.zero);
      expect(
        container.read(tripNotifierProvider(tripId)).value,
        TripState.driverAssigned(driver: testDriver, driverLocation: testDriverLoc),
      );

      // DriverAssigned -> EnRoute
      tripRepo.emit(tripId, TripState.enRoute(currentDriverLocation: testDriverLoc));
      await Future.delayed(Duration.zero);
      expect(
        container.read(tripNotifierProvider(tripId)).value,
        TripState.enRoute(currentDriverLocation: testDriverLoc),
      );

      // EnRoute -> Completed
      tripRepo.emit(tripId, TripState.completed(receipt: testFare));
      await Future.delayed(Duration.zero);
      expect(
        container.read(tripNotifierProvider(tripId)).value,
        TripState.completed(receipt: testFare),
      );
    });

    test('Stream emissions of invalid transitions are ignored', () async {
      await container.read(tripNotifierProvider(tripId).future);

      // Attempt invalid transition directly from idle to enRoute
      tripRepo.emit(tripId, TripState.enRoute(currentDriverLocation: testDriverLoc));
      await Future.delayed(Duration.zero);
      
      // Should remain idle
      expect(
        container.read(tripNotifierProvider(tripId)).value,
        const TripState.idle(),
      );
    });
  });
}
