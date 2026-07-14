import 'package:mani_cabs/features/on_demand/domain/models/trip_state.dart';

abstract class TripRepository {
  /// Exposes a stream of status updates for the specified trip.
  Stream<TripState> watchTrip(String tripId);

  /// Fetches the latest known state of the specified trip.
  Future<TripState> getTripState(String tripId);

  /// Synchronously fetches the latest known state of the specified trip.
  TripState getTripStateSync(String tripId);
}
