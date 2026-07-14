import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mani_cabs/features/on_demand/domain/models/trip_state.dart';
import 'package:mani_cabs/features/on_demand/data/repositories/trip_repository_impl.dart';

part 'trip_notifier.g.dart';

@Riverpod(keepAlive: true)
class TripNotifier extends _$TripNotifier {
  StreamSubscription<TripState>? _subscription;
  Timer? _reconnectTimer;
  bool _isConnecting = false;

  @override
  FutureOr<TripState> build(String tripId) {
    ref.onDispose(() {
      _subscription?.cancel();
      _reconnectTimer?.cancel();
    });

    _subscribeToTripUpdates(tripId);

    // Initial state fetched synchronously from repository.
    return ref.read(tripRepositoryProvider).getTripStateSync(tripId);
  }

  void _subscribeToTripUpdates(String tripId) {
    if (_isConnecting) return;
    _isConnecting = true;

    _subscription?.cancel();
    _reconnectTimer?.cancel();

    final repo = ref.read(tripRepositoryProvider);

    _subscription = repo.watchTrip(tripId).listen(
      (newState) {
        _isConnecting = false;
        
        final current = state.value ?? const TripState.idle();
        if (_isValidTransition(current, newState)) {
          state = AsyncValue.data(newState);
        } else {
          // Block invalid transitions and log error.
          debugPrint('State Machine Validation Error: Transition from $current to $newState is invalid.');
        }
      },
      onError: (err, stack) {
        _isConnecting = false;
        state = AsyncValue.error(err, stack);
        
        // Resilience logic: schedule a reconnect / poll
        _scheduleReconnect(tripId);
      },
      onDone: () {
        _isConnecting = false;
        _scheduleReconnect(tripId);
      },
    );
  }

  void _scheduleReconnect(String tripId) {
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 4), () {
      _rehydrateStateAndResubscribe(tripId);
    });
  }

  Future<void> _rehydrateStateAndResubscribe(String tripId) async {
    try {
      final latestState = await ref.read(tripRepositoryProvider).getTripState(tripId);
      final current = state.value ?? const TripState.idle();
      
      // Update state if we fetched a valid next state during offline period.
      if (latestState != current && _isValidTransition(current, latestState)) {
        state = AsyncValue.data(latestState);
      }
      
      _subscribeToTripUpdates(tripId);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      _scheduleReconnect(tripId);
    }
  }

  /// State machine transitions validator.
  bool _isValidTransition(TripState current, TripState next) {
    return current.map(
      idle: (_) => next.maybeWhen(
        searching: (pickup, dropoff) => true,
        orElse: () => false,
      ),
      searching: (_) => next.maybeWhen(
        driverAssigned: (driver, driverLocation) => true,
        idle: () => true, // search cancelled
        orElse: () => false,
      ),
      driverAssigned: (_) => next.maybeWhen(
        enRoute: (_) => true,
        idle: () => true, // trip cancelled
        orElse: () => false,
      ),
      enRoute: (_) => next.maybeWhen(
        completed: (_) => true,
        idle: () => true, // abnormal trip cancellation
        orElse: () => false,
      ),
      completed: (_) => next.maybeWhen(
        idle: () => true,
        orElse: () => false,
      ),
    );
  }

  /// Force a transition locally (e.g. initiating searches or cancel).
  /// This validates transitions before updating local state.
  void updateState(TripState nextState) {
    final current = state.value ?? const TripState.idle();
    if (!_isValidTransition(current, nextState)) {
      throw StateError('Invalid state machine transition: Cannot transition from $current to $nextState.');
    }
    state = AsyncValue.data(nextState);
  }
}
