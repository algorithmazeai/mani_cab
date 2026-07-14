import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mani_cabs/core/services/firestore_service.dart';

part 'auth_notifier.g.dart';

/// Stream provider that listens to real-time auth changes.
@Riverpod(keepAlive: true)
Stream<User?> authState(Ref ref) {
  return FirebaseAuth.instance.authStateChanges();
}

/// The states of the interactive login form.
enum LoginStep {
  enterPhone,
  verifyOtp,
  loading,
  success,
  error,
}

class PhoneAuthState {
  final LoginStep step;
  final String? verificationId;
  final String? phoneNumber;
  final String? errorMessage;

  PhoneAuthState({
    required this.step,
    this.verificationId,
    this.phoneNumber,
    this.errorMessage,
  });

  PhoneAuthState copyWith({
    LoginStep? step,
    String? verificationId,
    String? phoneNumber,
    String? errorMessage,
  }) {
    return PhoneAuthState(
      step: step ?? this.step,
      verificationId: verificationId ?? this.verificationId,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

@riverpod
class PhoneAuthNotifier extends _$PhoneAuthNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  PhoneAuthState build() {
    return PhoneAuthState(step: LoginStep.enterPhone);
  }

  /// Initiates the phone number verification process.
  Future<void> sendOtp(String rawPhone) async {
    // Standardize to Indian format if it starts with 10 digits
    String phone = rawPhone.trim();
    if (phone.length == 10) {
      phone = '+91$phone';
    } else if (!phone.startsWith('+')) {
      phone = '+91$phone';
    }

    state = PhoneAuthState(step: LoginStep.loading, phoneNumber: phone);

    if (kIsWeb) {
      try {
        final confirmationResult = await _auth.signInWithPhoneNumber(phone);
        state = PhoneAuthState(
          step: LoginStep.verifyOtp,
          phoneNumber: phone,
          verificationId: confirmationResult.verificationId,
        );
        // Save the result inside a temporary field or cache to confirm later
        _webConfirmationResult = confirmationResult;
      } catch (e) {
        state = PhoneAuthState(
          step: LoginStep.error,
          errorMessage: e.toString().replaceAll(RegExp(r'\[.*\]'), '').trim(),
        );
      }
    } else {
      // Mobile verification flow (Android/iOS)
      try {
        await _auth.verifyPhoneNumber(
          phoneNumber: phone,
          verificationCompleted: (PhoneAuthCredential credential) async {
            await _auth.signInWithCredential(credential);
            state = PhoneAuthState(step: LoginStep.success);
          },
          verificationFailed: (FirebaseAuthException e) {
            state = PhoneAuthState(
              step: LoginStep.error,
              errorMessage: e.message ?? 'Verification failed',
            );
          },
          codeSent: (String verificationId, int? resendToken) {
            state = PhoneAuthState(
              step: LoginStep.verifyOtp,
              phoneNumber: phone,
              verificationId: verificationId,
            );
          },
          codeAutoRetrievalTimeout: (String verificationId) {},
        );
      } catch (e) {
        state = PhoneAuthState(
          step: LoginStep.error,
          errorMessage: e.toString(),
        );
      }
    }
  }

  // Store the confirmation result for Web platform
  ConfirmationResult? _webConfirmationResult;

  /// Verifies the OTP entered by the user.
  Future<void> verifyOtp(String code) async {
    final verificationId = state.verificationId;
    final phone = state.phoneNumber;

    state = state.copyWith(step: LoginStep.loading);

    try {
      UserCredential userCredential;
      if (kIsWeb && _webConfirmationResult != null) {
        userCredential = await _webConfirmationResult!.confirm(code);
      } else {
        final credential = PhoneAuthProvider.credential(
          verificationId: verificationId ?? '',
          smsCode: code,
        );
        userCredential = await _auth.signInWithCredential(credential);
      }

      final user = userCredential.user;
      if (user != null) {
        // Create user document in Firestore automatically
        final firestoreSvc = ref.read(firestoreServiceProvider);
        await firestoreSvc.upsertUser(user.uid, {
          'phoneNumber': user.phoneNumber ?? phone,
          'role': 'rider',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      state = PhoneAuthState(step: LoginStep.success);
    } catch (e) {
      state = state.copyWith(
        step: LoginStep.verifyOtp,
        errorMessage: 'Invalid OTP code. Please try again.',
      );
    }
  }

  /// Resets the auth step to entering phone number.
  void reset() {
    state = PhoneAuthState(step: LoginStep.enterPhone);
    _webConfirmationResult = null;
  }

  /// Sign out.
  Future<void> signOut() async {
    await _auth.signOut();
    reset();
  }
}
