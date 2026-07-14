// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocationImpl _$$LocationImplFromJson(Map<String, dynamic> json) =>
    _$LocationImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] as String?,
    );

Map<String, dynamic> _$$LocationImplToJson(_$LocationImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
    };

_$DriverImpl _$$DriverImplFromJson(Map<String, dynamic> json) => _$DriverImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  phoneNumber: json['phoneNumber'] as String,
  vehiclePlate: json['vehiclePlate'] as String,
  rating: (json['rating'] as num).toDouble(),
);

Map<String, dynamic> _$$DriverImplToJson(_$DriverImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phoneNumber': instance.phoneNumber,
      'vehiclePlate': instance.vehiclePlate,
      'rating': instance.rating,
    };

_$FareImpl _$$FareImplFromJson(Map<String, dynamic> json) => _$FareImpl(
  baseFare: (json['baseFare'] as num).toDouble(),
  distanceFare: (json['distanceFare'] as num).toDouble(),
  durationFare: (json['durationFare'] as num).toDouble(),
  surgeMultiplier: (json['surgeMultiplier'] as num).toDouble(),
  totalFare: (json['totalFare'] as num).toDouble(),
);

Map<String, dynamic> _$$FareImplToJson(_$FareImpl instance) =>
    <String, dynamic>{
      'baseFare': instance.baseFare,
      'distanceFare': instance.distanceFare,
      'durationFare': instance.durationFare,
      'surgeMultiplier': instance.surgeMultiplier,
      'totalFare': instance.totalFare,
    };
