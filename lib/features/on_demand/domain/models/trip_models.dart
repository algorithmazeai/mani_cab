import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_models.freezed.dart';
part 'trip_models.g.dart';

@freezed
class Location with _$Location {
  const factory Location({
    required double latitude,
    required double longitude,
    String? address,
  }) = _Location;

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);
}

@freezed
class Driver with _$Driver {
  const factory Driver({
    required String id,
    required String name,
    required String phoneNumber,
    required String vehiclePlate,
    required double rating,
  }) = _Driver;

  factory Driver.fromJson(Map<String, dynamic> json) =>
      _$DriverFromJson(json);
}

@freezed
class Fare with _$Fare {
  const factory Fare({
    required double baseFare,
    required double distanceFare,
    required double durationFare,
    required double surgeMultiplier,
    required double totalFare,
  }) = _Fare;

  factory Fare.fromJson(Map<String, dynamic> json) =>
      _$FareFromJson(json);
}
