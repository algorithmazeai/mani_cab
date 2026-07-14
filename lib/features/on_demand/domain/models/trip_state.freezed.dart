// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TripState _$TripStateFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'idle':
      return _Idle.fromJson(json);
    case 'searching':
      return _Searching.fromJson(json);
    case 'driverAssigned':
      return _DriverAssigned.fromJson(json);
    case 'enRoute':
      return _EnRoute.fromJson(json);
    case 'completed':
      return _Completed.fromJson(json);

    default:
      throw CheckedFromJsonException(
        json,
        'runtimeType',
        'TripState',
        'Invalid union type "${json['runtimeType']}"!',
      );
  }
}

/// @nodoc
mixin _$TripState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(Location pickup, Location dropoff) searching,
    required TResult Function(Driver driver, Location driverLocation)
    driverAssigned,
    required TResult Function(Location currentDriverLocation) enRoute,
    required TResult Function(Fare receipt) completed,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(Location pickup, Location dropoff)? searching,
    TResult? Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult? Function(Location currentDriverLocation)? enRoute,
    TResult? Function(Fare receipt)? completed,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(Location pickup, Location dropoff)? searching,
    TResult Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult Function(Location currentDriverLocation)? enRoute,
    TResult Function(Fare receipt)? completed,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Searching value) searching,
    required TResult Function(_DriverAssigned value) driverAssigned,
    required TResult Function(_EnRoute value) enRoute,
    required TResult Function(_Completed value) completed,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_DriverAssigned value)? driverAssigned,
    TResult? Function(_EnRoute value)? enRoute,
    TResult? Function(_Completed value)? completed,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Searching value)? searching,
    TResult Function(_DriverAssigned value)? driverAssigned,
    TResult Function(_EnRoute value)? enRoute,
    TResult Function(_Completed value)? completed,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Serializes this TripState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TripStateCopyWith<$Res> {
  factory $TripStateCopyWith(TripState value, $Res Function(TripState) then) =
      _$TripStateCopyWithImpl<$Res, TripState>;
}

/// @nodoc
class _$TripStateCopyWithImpl<$Res, $Val extends TripState>
    implements $TripStateCopyWith<$Res> {
  _$TripStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$IdleImplCopyWith<$Res> {
  factory _$$IdleImplCopyWith(
    _$IdleImpl value,
    $Res Function(_$IdleImpl) then,
  ) = __$$IdleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$IdleImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$IdleImpl>
    implements _$$IdleImplCopyWith<$Res> {
  __$$IdleImplCopyWithImpl(_$IdleImpl _value, $Res Function(_$IdleImpl) _then)
    : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$IdleImpl implements _Idle {
  const _$IdleImpl({final String? $type}) : $type = $type ?? 'idle';

  factory _$IdleImpl.fromJson(Map<String, dynamic> json) =>
      _$$IdleImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'TripState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$IdleImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(Location pickup, Location dropoff) searching,
    required TResult Function(Driver driver, Location driverLocation)
    driverAssigned,
    required TResult Function(Location currentDriverLocation) enRoute,
    required TResult Function(Fare receipt) completed,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(Location pickup, Location dropoff)? searching,
    TResult? Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult? Function(Location currentDriverLocation)? enRoute,
    TResult? Function(Fare receipt)? completed,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(Location pickup, Location dropoff)? searching,
    TResult Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult Function(Location currentDriverLocation)? enRoute,
    TResult Function(Fare receipt)? completed,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Searching value) searching,
    required TResult Function(_DriverAssigned value) driverAssigned,
    required TResult Function(_EnRoute value) enRoute,
    required TResult Function(_Completed value) completed,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_DriverAssigned value)? driverAssigned,
    TResult? Function(_EnRoute value)? enRoute,
    TResult? Function(_Completed value)? completed,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Searching value)? searching,
    TResult Function(_DriverAssigned value)? driverAssigned,
    TResult Function(_EnRoute value)? enRoute,
    TResult Function(_Completed value)? completed,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$IdleImplToJson(this);
  }
}

abstract class _Idle implements TripState {
  const factory _Idle() = _$IdleImpl;

  factory _Idle.fromJson(Map<String, dynamic> json) = _$IdleImpl.fromJson;
}

/// @nodoc
abstract class _$$SearchingImplCopyWith<$Res> {
  factory _$$SearchingImplCopyWith(
    _$SearchingImpl value,
    $Res Function(_$SearchingImpl) then,
  ) = __$$SearchingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Location pickup, Location dropoff});

  $LocationCopyWith<$Res> get pickup;
  $LocationCopyWith<$Res> get dropoff;
}

/// @nodoc
class __$$SearchingImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$SearchingImpl>
    implements _$$SearchingImplCopyWith<$Res> {
  __$$SearchingImplCopyWithImpl(
    _$SearchingImpl _value,
    $Res Function(_$SearchingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? pickup = null, Object? dropoff = null}) {
    return _then(
      _$SearchingImpl(
        pickup: null == pickup
            ? _value.pickup
            : pickup // ignore: cast_nullable_to_non_nullable
                  as Location,
        dropoff: null == dropoff
            ? _value.dropoff
            : dropoff // ignore: cast_nullable_to_non_nullable
                  as Location,
      ),
    );
  }

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res> get pickup {
    return $LocationCopyWith<$Res>(_value.pickup, (value) {
      return _then(_value.copyWith(pickup: value));
    });
  }

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res> get dropoff {
    return $LocationCopyWith<$Res>(_value.dropoff, (value) {
      return _then(_value.copyWith(dropoff: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _$SearchingImpl implements _Searching {
  const _$SearchingImpl({
    required this.pickup,
    required this.dropoff,
    final String? $type,
  }) : $type = $type ?? 'searching';

  factory _$SearchingImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchingImplFromJson(json);

  @override
  final Location pickup;
  @override
  final Location dropoff;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'TripState.searching(pickup: $pickup, dropoff: $dropoff)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchingImpl &&
            (identical(other.pickup, pickup) || other.pickup == pickup) &&
            (identical(other.dropoff, dropoff) || other.dropoff == dropoff));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pickup, dropoff);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchingImplCopyWith<_$SearchingImpl> get copyWith =>
      __$$SearchingImplCopyWithImpl<_$SearchingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(Location pickup, Location dropoff) searching,
    required TResult Function(Driver driver, Location driverLocation)
    driverAssigned,
    required TResult Function(Location currentDriverLocation) enRoute,
    required TResult Function(Fare receipt) completed,
  }) {
    return searching(pickup, dropoff);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(Location pickup, Location dropoff)? searching,
    TResult? Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult? Function(Location currentDriverLocation)? enRoute,
    TResult? Function(Fare receipt)? completed,
  }) {
    return searching?.call(pickup, dropoff);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(Location pickup, Location dropoff)? searching,
    TResult Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult Function(Location currentDriverLocation)? enRoute,
    TResult Function(Fare receipt)? completed,
    required TResult orElse(),
  }) {
    if (searching != null) {
      return searching(pickup, dropoff);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Searching value) searching,
    required TResult Function(_DriverAssigned value) driverAssigned,
    required TResult Function(_EnRoute value) enRoute,
    required TResult Function(_Completed value) completed,
  }) {
    return searching(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_DriverAssigned value)? driverAssigned,
    TResult? Function(_EnRoute value)? enRoute,
    TResult? Function(_Completed value)? completed,
  }) {
    return searching?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Searching value)? searching,
    TResult Function(_DriverAssigned value)? driverAssigned,
    TResult Function(_EnRoute value)? enRoute,
    TResult Function(_Completed value)? completed,
    required TResult orElse(),
  }) {
    if (searching != null) {
      return searching(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchingImplToJson(this);
  }
}

abstract class _Searching implements TripState {
  const factory _Searching({
    required final Location pickup,
    required final Location dropoff,
  }) = _$SearchingImpl;

  factory _Searching.fromJson(Map<String, dynamic> json) =
      _$SearchingImpl.fromJson;

  Location get pickup;
  Location get dropoff;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchingImplCopyWith<_$SearchingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DriverAssignedImplCopyWith<$Res> {
  factory _$$DriverAssignedImplCopyWith(
    _$DriverAssignedImpl value,
    $Res Function(_$DriverAssignedImpl) then,
  ) = __$$DriverAssignedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Driver driver, Location driverLocation});

  $DriverCopyWith<$Res> get driver;
  $LocationCopyWith<$Res> get driverLocation;
}

/// @nodoc
class __$$DriverAssignedImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$DriverAssignedImpl>
    implements _$$DriverAssignedImplCopyWith<$Res> {
  __$$DriverAssignedImplCopyWithImpl(
    _$DriverAssignedImpl _value,
    $Res Function(_$DriverAssignedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? driver = null, Object? driverLocation = null}) {
    return _then(
      _$DriverAssignedImpl(
        driver: null == driver
            ? _value.driver
            : driver // ignore: cast_nullable_to_non_nullable
                  as Driver,
        driverLocation: null == driverLocation
            ? _value.driverLocation
            : driverLocation // ignore: cast_nullable_to_non_nullable
                  as Location,
      ),
    );
  }

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DriverCopyWith<$Res> get driver {
    return $DriverCopyWith<$Res>(_value.driver, (value) {
      return _then(_value.copyWith(driver: value));
    });
  }

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res> get driverLocation {
    return $LocationCopyWith<$Res>(_value.driverLocation, (value) {
      return _then(_value.copyWith(driverLocation: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _$DriverAssignedImpl implements _DriverAssigned {
  const _$DriverAssignedImpl({
    required this.driver,
    required this.driverLocation,
    final String? $type,
  }) : $type = $type ?? 'driverAssigned';

  factory _$DriverAssignedImpl.fromJson(Map<String, dynamic> json) =>
      _$$DriverAssignedImplFromJson(json);

  @override
  final Driver driver;
  @override
  final Location driverLocation;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'TripState.driverAssigned(driver: $driver, driverLocation: $driverLocation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverAssignedImpl &&
            (identical(other.driver, driver) || other.driver == driver) &&
            (identical(other.driverLocation, driverLocation) ||
                other.driverLocation == driverLocation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, driver, driverLocation);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverAssignedImplCopyWith<_$DriverAssignedImpl> get copyWith =>
      __$$DriverAssignedImplCopyWithImpl<_$DriverAssignedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(Location pickup, Location dropoff) searching,
    required TResult Function(Driver driver, Location driverLocation)
    driverAssigned,
    required TResult Function(Location currentDriverLocation) enRoute,
    required TResult Function(Fare receipt) completed,
  }) {
    return driverAssigned(driver, driverLocation);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(Location pickup, Location dropoff)? searching,
    TResult? Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult? Function(Location currentDriverLocation)? enRoute,
    TResult? Function(Fare receipt)? completed,
  }) {
    return driverAssigned?.call(driver, driverLocation);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(Location pickup, Location dropoff)? searching,
    TResult Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult Function(Location currentDriverLocation)? enRoute,
    TResult Function(Fare receipt)? completed,
    required TResult orElse(),
  }) {
    if (driverAssigned != null) {
      return driverAssigned(driver, driverLocation);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Searching value) searching,
    required TResult Function(_DriverAssigned value) driverAssigned,
    required TResult Function(_EnRoute value) enRoute,
    required TResult Function(_Completed value) completed,
  }) {
    return driverAssigned(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_DriverAssigned value)? driverAssigned,
    TResult? Function(_EnRoute value)? enRoute,
    TResult? Function(_Completed value)? completed,
  }) {
    return driverAssigned?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Searching value)? searching,
    TResult Function(_DriverAssigned value)? driverAssigned,
    TResult Function(_EnRoute value)? enRoute,
    TResult Function(_Completed value)? completed,
    required TResult orElse(),
  }) {
    if (driverAssigned != null) {
      return driverAssigned(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DriverAssignedImplToJson(this);
  }
}

abstract class _DriverAssigned implements TripState {
  const factory _DriverAssigned({
    required final Driver driver,
    required final Location driverLocation,
  }) = _$DriverAssignedImpl;

  factory _DriverAssigned.fromJson(Map<String, dynamic> json) =
      _$DriverAssignedImpl.fromJson;

  Driver get driver;
  Location get driverLocation;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverAssignedImplCopyWith<_$DriverAssignedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EnRouteImplCopyWith<$Res> {
  factory _$$EnRouteImplCopyWith(
    _$EnRouteImpl value,
    $Res Function(_$EnRouteImpl) then,
  ) = __$$EnRouteImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Location currentDriverLocation});

  $LocationCopyWith<$Res> get currentDriverLocation;
}

/// @nodoc
class __$$EnRouteImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$EnRouteImpl>
    implements _$$EnRouteImplCopyWith<$Res> {
  __$$EnRouteImplCopyWithImpl(
    _$EnRouteImpl _value,
    $Res Function(_$EnRouteImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? currentDriverLocation = null}) {
    return _then(
      _$EnRouteImpl(
        currentDriverLocation: null == currentDriverLocation
            ? _value.currentDriverLocation
            : currentDriverLocation // ignore: cast_nullable_to_non_nullable
                  as Location,
      ),
    );
  }

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res> get currentDriverLocation {
    return $LocationCopyWith<$Res>(_value.currentDriverLocation, (value) {
      return _then(_value.copyWith(currentDriverLocation: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _$EnRouteImpl implements _EnRoute {
  const _$EnRouteImpl({
    required this.currentDriverLocation,
    final String? $type,
  }) : $type = $type ?? 'enRoute';

  factory _$EnRouteImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnRouteImplFromJson(json);

  @override
  final Location currentDriverLocation;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'TripState.enRoute(currentDriverLocation: $currentDriverLocation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnRouteImpl &&
            (identical(other.currentDriverLocation, currentDriverLocation) ||
                other.currentDriverLocation == currentDriverLocation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, currentDriverLocation);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EnRouteImplCopyWith<_$EnRouteImpl> get copyWith =>
      __$$EnRouteImplCopyWithImpl<_$EnRouteImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(Location pickup, Location dropoff) searching,
    required TResult Function(Driver driver, Location driverLocation)
    driverAssigned,
    required TResult Function(Location currentDriverLocation) enRoute,
    required TResult Function(Fare receipt) completed,
  }) {
    return enRoute(currentDriverLocation);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(Location pickup, Location dropoff)? searching,
    TResult? Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult? Function(Location currentDriverLocation)? enRoute,
    TResult? Function(Fare receipt)? completed,
  }) {
    return enRoute?.call(currentDriverLocation);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(Location pickup, Location dropoff)? searching,
    TResult Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult Function(Location currentDriverLocation)? enRoute,
    TResult Function(Fare receipt)? completed,
    required TResult orElse(),
  }) {
    if (enRoute != null) {
      return enRoute(currentDriverLocation);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Searching value) searching,
    required TResult Function(_DriverAssigned value) driverAssigned,
    required TResult Function(_EnRoute value) enRoute,
    required TResult Function(_Completed value) completed,
  }) {
    return enRoute(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_DriverAssigned value)? driverAssigned,
    TResult? Function(_EnRoute value)? enRoute,
    TResult? Function(_Completed value)? completed,
  }) {
    return enRoute?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Searching value)? searching,
    TResult Function(_DriverAssigned value)? driverAssigned,
    TResult Function(_EnRoute value)? enRoute,
    TResult Function(_Completed value)? completed,
    required TResult orElse(),
  }) {
    if (enRoute != null) {
      return enRoute(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$EnRouteImplToJson(this);
  }
}

abstract class _EnRoute implements TripState {
  const factory _EnRoute({required final Location currentDriverLocation}) =
      _$EnRouteImpl;

  factory _EnRoute.fromJson(Map<String, dynamic> json) = _$EnRouteImpl.fromJson;

  Location get currentDriverLocation;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnRouteImplCopyWith<_$EnRouteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CompletedImplCopyWith<$Res> {
  factory _$$CompletedImplCopyWith(
    _$CompletedImpl value,
    $Res Function(_$CompletedImpl) then,
  ) = __$$CompletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Fare receipt});

  $FareCopyWith<$Res> get receipt;
}

/// @nodoc
class __$$CompletedImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$CompletedImpl>
    implements _$$CompletedImplCopyWith<$Res> {
  __$$CompletedImplCopyWithImpl(
    _$CompletedImpl _value,
    $Res Function(_$CompletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? receipt = null}) {
    return _then(
      _$CompletedImpl(
        receipt: null == receipt
            ? _value.receipt
            : receipt // ignore: cast_nullable_to_non_nullable
                  as Fare,
      ),
    );
  }

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FareCopyWith<$Res> get receipt {
    return $FareCopyWith<$Res>(_value.receipt, (value) {
      return _then(_value.copyWith(receipt: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _$CompletedImpl implements _Completed {
  const _$CompletedImpl({required this.receipt, final String? $type})
    : $type = $type ?? 'completed';

  factory _$CompletedImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompletedImplFromJson(json);

  @override
  final Fare receipt;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'TripState.completed(receipt: $receipt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompletedImpl &&
            (identical(other.receipt, receipt) || other.receipt == receipt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, receipt);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompletedImplCopyWith<_$CompletedImpl> get copyWith =>
      __$$CompletedImplCopyWithImpl<_$CompletedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(Location pickup, Location dropoff) searching,
    required TResult Function(Driver driver, Location driverLocation)
    driverAssigned,
    required TResult Function(Location currentDriverLocation) enRoute,
    required TResult Function(Fare receipt) completed,
  }) {
    return completed(receipt);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(Location pickup, Location dropoff)? searching,
    TResult? Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult? Function(Location currentDriverLocation)? enRoute,
    TResult? Function(Fare receipt)? completed,
  }) {
    return completed?.call(receipt);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(Location pickup, Location dropoff)? searching,
    TResult Function(Driver driver, Location driverLocation)? driverAssigned,
    TResult Function(Location currentDriverLocation)? enRoute,
    TResult Function(Fare receipt)? completed,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed(receipt);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Searching value) searching,
    required TResult Function(_DriverAssigned value) driverAssigned,
    required TResult Function(_EnRoute value) enRoute,
    required TResult Function(_Completed value) completed,
  }) {
    return completed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_DriverAssigned value)? driverAssigned,
    TResult? Function(_EnRoute value)? enRoute,
    TResult? Function(_Completed value)? completed,
  }) {
    return completed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Searching value)? searching,
    TResult Function(_DriverAssigned value)? driverAssigned,
    TResult Function(_EnRoute value)? enRoute,
    TResult Function(_Completed value)? completed,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CompletedImplToJson(this);
  }
}

abstract class _Completed implements TripState {
  const factory _Completed({required final Fare receipt}) = _$CompletedImpl;

  factory _Completed.fromJson(Map<String, dynamic> json) =
      _$CompletedImpl.fromJson;

  Fare get receipt;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompletedImplCopyWith<_$CompletedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
