import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mani_cabs/features/on_demand/domain/models/trip_state.dart';
import 'package:mani_cabs/features/on_demand/domain/repositories/trip_repository.dart';

part 'trip_repository_impl.g.dart';

class TripRepositoryImpl implements TripRepository {
  final Map<String, StreamController<TripState>> _controllers = {};
  final Map<String, TripState> _currentStates = {};

  StreamController<TripState> _getOrCreateController(String tripId) {
    return _controllers.putIfAbsent(tripId, () {
      return StreamController<TripState>.broadcast();
    });
  }

  @override
  Stream<TripState> watchTrip(String tripId) {
    return _getOrCreateController(tripId).stream;
  }

  @override
  Future<TripState> getTripState(String tripId) async {
    // Return latest state or default to idle
    return _currentStates[tripId] ?? const TripState.idle();
  }

  @override
  TripState getTripStateSync(String tripId) {
    return _currentStates[tripId] ?? const TripState.idle();
  }

  /// Helper to emit state changes (simulates server-side pushing).
  void emit(String tripId, TripState state) {
    _currentStates[tripId] = state;
    if (_controllers.containsKey(tripId)) {
      _controllers[tripId]!.add(state);
    }
  }

  /// Helper to emit errors (simulates connection drops).
  void emitError(String tripId, Object error) {
    if (_controllers.containsKey(tripId)) {
      _controllers[tripId]!.addError(error);
    }
  }

  /// Helper to close a stream simulation.
  void closeStream(String tripId) {
    if (_controllers.containsKey(tripId)) {
      _controllers[tripId]!.close();
      _controllers.remove(tripId);
    }
  }
}

@Riverpod(keepAlive: true)
TripRepository tripRepository(Ref ref) {
  final repo = TripRepositoryImpl();
  ref.onDispose(() {
    for (final controller in repo._controllers.values) {
      controller.close();
    }
  });
  return repo;
}
