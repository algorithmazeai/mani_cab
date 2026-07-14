// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IdleImpl _$$IdleImplFromJson(Map<String, dynamic> json) =>
    _$IdleImpl($type: json['runtimeType'] as String?);

Map<String, dynamic> _$$IdleImplToJson(_$IdleImpl instance) =>
    <String, dynamic>{'runtimeType': instance.$type};

_$SearchingImpl _$$SearchingImplFromJson(Map<String, dynamic> json) =>
    _$SearchingImpl(
      pickup: Location.fromJson(json['pickup'] as Map<String, dynamic>),
      dropoff: Location.fromJson(json['dropoff'] as Map<String, dynamic>),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$SearchingImplToJson(_$SearchingImpl instance) =>
    <String, dynamic>{
      'pickup': instance.pickup,
      'dropoff': instance.dropoff,
      'runtimeType': instance.$type,
    };

_$DriverAssignedImpl _$$DriverAssignedImplFromJson(Map<String, dynamic> json) =>
    _$DriverAssignedImpl(
      driver: Driver.fromJson(json['driver'] as Map<String, dynamic>),
      driverLocation: Location.fromJson(
        json['driverLocation'] as Map<String, dynamic>,
      ),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$DriverAssignedImplToJson(
  _$DriverAssignedImpl instance,
) => <String, dynamic>{
  'driver': instance.driver,
  'driverLocation': instance.driverLocation,
  'runtimeType': instance.$type,
};

_$EnRouteImpl _$$EnRouteImplFromJson(Map<String, dynamic> json) =>
    _$EnRouteImpl(
      currentDriverLocation: Location.fromJson(
        json['currentDriverLocation'] as Map<String, dynamic>,
      ),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$EnRouteImplToJson(_$EnRouteImpl instance) =>
    <String, dynamic>{
      'currentDriverLocation': instance.currentDriverLocation,
      'runtimeType': instance.$type,
    };

_$CompletedImpl _$$CompletedImplFromJson(Map<String, dynamic> json) =>
    _$CompletedImpl(
      receipt: Fare.fromJson(json['receipt'] as Map<String, dynamic>),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$CompletedImplToJson(_$CompletedImpl instance) =>
    <String, dynamic>{
      'receipt': instance.receipt,
      'runtimeType': instance.$type,
    };
