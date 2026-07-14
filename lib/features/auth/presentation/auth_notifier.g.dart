// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$authStateHash() => r'082d3aa7e6304f2b38b5ffb257c823b0c7608c15';

/// Stream provider that listens to real-time auth changes.
///
/// Copied from [authState].
@ProviderFor(authState)
final authStateProvider = StreamProvider<User?>.internal(
  authState,
  name: r'authStateProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AuthStateRef = StreamProviderRef<User?>;
String _$phoneAuthNotifierHash() => r'0eba48d323deb66933e9328d3c81329e394f4e60';

/// See also [PhoneAuthNotifier].
@ProviderFor(PhoneAuthNotifier)
final phoneAuthNotifierProvider =
    AutoDisposeNotifierProvider<PhoneAuthNotifier, PhoneAuthState>.internal(
      PhoneAuthNotifier.new,
      name: r'phoneAuthNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$phoneAuthNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$PhoneAuthNotifier = AutoDisposeNotifier<PhoneAuthState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
