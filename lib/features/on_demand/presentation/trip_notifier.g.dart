// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$tripNotifierHash() => r'7241247344c547a99f30b337596bb65afb49619b';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$TripNotifier extends BuildlessAsyncNotifier<TripState> {
  late final String tripId;

  FutureOr<TripState> build(String tripId);
}

/// See also [TripNotifier].
@ProviderFor(TripNotifier)
const tripNotifierProvider = TripNotifierFamily();

/// See also [TripNotifier].
class TripNotifierFamily extends Family<AsyncValue<TripState>> {
  /// See also [TripNotifier].
  const TripNotifierFamily();

  /// See also [TripNotifier].
  TripNotifierProvider call(String tripId) {
    return TripNotifierProvider(tripId);
  }

  @override
  TripNotifierProvider getProviderOverride(
    covariant TripNotifierProvider provider,
  ) {
    return call(provider.tripId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'tripNotifierProvider';
}

/// See also [TripNotifier].
class TripNotifierProvider
    extends AsyncNotifierProviderImpl<TripNotifier, TripState> {
  /// See also [TripNotifier].
  TripNotifierProvider(String tripId)
    : this._internal(
        () => TripNotifier()..tripId = tripId,
        from: tripNotifierProvider,
        name: r'tripNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$tripNotifierHash,
        dependencies: TripNotifierFamily._dependencies,
        allTransitiveDependencies:
            TripNotifierFamily._allTransitiveDependencies,
        tripId: tripId,
      );

  TripNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.tripId,
  }) : super.internal();

  final String tripId;

  @override
  FutureOr<TripState> runNotifierBuild(covariant TripNotifier notifier) {
    return notifier.build(tripId);
  }

  @override
  Override overrideWith(TripNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: TripNotifierProvider._internal(
        () => create()..tripId = tripId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        tripId: tripId,
      ),
    );
  }

  @override
  AsyncNotifierProviderElement<TripNotifier, TripState> createElement() {
    return _TripNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is TripNotifierProvider && other.tripId == tripId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, tripId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin TripNotifierRef on AsyncNotifierProviderRef<TripState> {
  /// The parameter `tripId` of this provider.
  String get tripId;
}

class _TripNotifierProviderElement
    extends AsyncNotifierProviderElement<TripNotifier, TripState>
    with TripNotifierRef {
  _TripNotifierProviderElement(super.provider);

  @override
  String get tripId => (origin as TripNotifierProvider).tripId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
