import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'firestore_service.g.dart';

/// A centralized Firestore service used throughout Mani Cabs.
///
/// Collections:
///   /trips/{tripId}     – live & historical trip records
///   /users/{userId}     – rider profiles
///   /drivers/{driverId} – driver profiles + real-time location
class FirestoreService {
  final FirebaseFirestore _db;

  FirestoreService({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;

  // ─── Collection references ────────────────────────────────────────────────

  CollectionReference<Map<String, dynamic>> get _trips =>
      _db.collection('trips');

  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('users');

  CollectionReference<Map<String, dynamic>> get _drivers =>
      _db.collection('drivers');

  // ─── TRIPS ────────────────────────────────────────────────────────────────

  /// Creates a new trip document and returns its auto-generated ID.
  Future<String> createTrip({
    required String riderId,
    required Map<String, dynamic> pickup,
    required Map<String, dynamic> dropoff,
    required String vehicleType,
  }) async {
    final doc = await _trips.add({
      'riderId': riderId,
      'pickup': pickup,
      'dropoff': dropoff,
      'vehicleType': vehicleType,
      'status': 'searching',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    return doc.id;
  }

  /// Updates the status of an existing trip.
  Future<void> updateTripStatus(String tripId, String status,
      {Map<String, dynamic>? extra}) async {
    await _trips.doc(tripId).update({
      'status': status,
      'updatedAt': FieldValue.serverTimestamp(),
      if (extra != null) ...extra,
    });
  }

  /// Assigns a driver to a trip.
  Future<void> assignDriver(String tripId, Map<String, dynamic> driver) async {
    await _trips.doc(tripId).update({
      'driver': driver,
      'status': 'driver_assigned',
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Saves the completed fare breakdown to a trip.
  Future<void> completeTripWithFare(
      String tripId, Map<String, dynamic> fare) async {
    await _trips.doc(tripId).update({
      'fare': fare,
      'status': 'completed',
      'completedAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Streams live trip updates (used for real-time driver tracking UI).
  Stream<DocumentSnapshot<Map<String, dynamic>>> tripStream(String tripId) {
    return _trips.doc(tripId).snapshots();
  }

  /// Fetches the most recent trips for a rider (last 10).
  Future<List<Map<String, dynamic>>> getRiderTripHistory(
      String riderId) async {
    final snap = await _trips
        .where('riderId', isEqualTo: riderId)
        .orderBy('createdAt', descending: true)
        .limit(10)
        .get();
    return snap.docs.map((d) => {'id': d.id, ...d.data()}).toList();
  }

  // ─── USERS ────────────────────────────────────────────────────────────────

  /// Creates or updates a rider's profile document.
  Future<void> upsertUser(String userId, Map<String, dynamic> data) async {
    await _users.doc(userId).set(
      {...data, 'updatedAt': FieldValue.serverTimestamp()},
      SetOptions(merge: true),
    );
  }

  /// Fetches a user document by ID.
  Future<Map<String, dynamic>?> getUser(String userId) async {
    final snap = await _users.doc(userId).get();
    if (!snap.exists) return null;
    return {'id': snap.id, ...snap.data()!};
  }

  // ─── DRIVERS ─────────────────────────────────────────────────────────────

  /// Updates a driver's real-time location in Firestore.
  Future<void> updateDriverLocation(
      String driverId, double lat, double lng) async {
    await _drivers.doc(driverId).set(
      {
        'location': {'latitude': lat, 'longitude': lng},
        'locationUpdatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  /// Streams all available drivers (used to show nearby driver markers).
  Stream<QuerySnapshot<Map<String, dynamic>>> availableDriversStream() {
    return _drivers.where('isAvailable', isEqualTo: true).snapshots();
  }

  /// Fetches a single driver document.
  Future<Map<String, dynamic>?> getDriver(String driverId) async {
    final snap = await _drivers.doc(driverId).get();
    if (!snap.exists) return null;
    return {'id': snap.id, ...snap.data()!};
  }
}

@Riverpod(keepAlive: true)
FirestoreService firestoreService(Ref ref) {
  return FirestoreService();
}
