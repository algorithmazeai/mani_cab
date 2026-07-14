import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mani_cabs/features/on_demand/domain/models/trip_models.dart';

part 'trip_state.freezed.dart';
part 'trip_state.g.dart';

@freezed
class TripState with _$TripState {
  const factory TripState.idle() = _Idle;
  
  const factory TripState.searching({
    required Location pickup,
    required Location dropoff,
  }) = _Searching;

  const factory TripState.driverAssigned({
    required Driver driver,
    required Location driverLocation,
  }) = _DriverAssigned;

  const factory TripState.enRoute({
    required Location currentDriverLocation,
  }) = _EnRoute;

  const factory TripState.completed({
    required Fare receipt,
  }) = _Completed;

  factory TripState.fromJson(Map<String, dynamic> json) =>
      _$TripStateFromJson(json);
}
