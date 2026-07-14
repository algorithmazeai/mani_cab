import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mani_cabs/core/theme/app_theme.dart';
import 'package:mani_cabs/features/auth/presentation/auth_notifier.dart';

class LoginSheet extends ConsumerStatefulWidget {
  const LoginSheet({super.key});

  @override
  ConsumerState<LoginSheet> createState() => _LoginSheetState();
}

class _LoginSheetState extends ConsumerState<LoginSheet> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();

  int _resendCountdown = 30;
  Timer? _countdownTimer;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    setState(() {
      _resendCountdown = 30;
    });
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCountdown > 0) {
        setState(() {
          _resendCountdown--;
        });
      } else {
        _countdownTimer?.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(phoneAuthNotifierProvider);
    final notifier = ref.read(phoneAuthNotifierProvider.notifier);

    // Automatically trigger countdown timer when OTP is sent
    ref.listen(phoneAuthNotifierProvider, (previous, next) {
      if (next.step == LoginStep.verifyOtp &&
          (previous == null || previous.step != LoginStep.verifyOtp)) {
        _startTimer();
      }
    });

    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.only(
        top: 16,
        left: 24,
        right: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Main Header Row (Shows Back arrow on verification step)
          Row(
            children: [
              if (authState.step == LoginStep.verifyOtp)
                GestureDetector(
                  onTap: () {
                    notifier.reset();
                    _otpController.clear();
                  },
                  child: const Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Icon(Icons.arrow_back, color: AppTheme.textPrimaryColor),
                  ),
                ),
              Text(
                authState.step == LoginStep.verifyOtp
                    ? 'Verify Mobile'
                    : 'Login / Sign up',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: AppTheme.textPrimaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            authState.step == LoginStep.verifyOtp
                ? 'Enter the 6-digit OTP code sent to ${authState.phoneNumber}'
                : 'Enter your phone number to book rides with Mani Cabs',
            style: const TextStyle(
              color: AppTheme.textSecondaryColor,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 24),

          // Form States
          if (authState.step == LoginStep.enterPhone) _buildPhoneForm(notifier),
          if (authState.step == LoginStep.verifyOtp) _buildOtpForm(notifier, authState),
          if (authState.step == LoginStep.loading) _buildLoadingState(),
          if (authState.step == LoginStep.success) _buildSuccessState(),
          if (authState.step == LoginStep.error) _buildErrorState(notifier, authState),
        ],
      ),
    );
  }

  // ── PHONE NUMBER ENTRY SCREEN ──────────────────────────────────────────────

  Widget _buildPhoneForm(PhoneAuthNotifier notifier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          maxLength: 10,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(
            counterText: '',
            prefixIcon: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Text(
                '🇮🇳  +91',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimaryColor,
                ),
              ),
            ),
            hintText: 'Enter mobile number',
          ),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            if (_phoneController.text.length == 10) {
              notifier.sendOtp(_phoneController.text);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please enter a valid 10-digit number')),
              );
            }
          },
          child: const Text('Next'),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            'By continuing, you agree to our Terms & Privacy Policy',
            style: TextStyle(color: AppTheme.textHintColor, fontSize: 11),
          ),
        ),
      ],
    );
  }

  // ── OTP CODE VERIFICATION SCREEN ───────────────────────────────────────────

  Widget _buildOtpForm(PhoneAuthNotifier notifier, PhoneAuthState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _otpController,
          keyboardType: TextInputType.number,
          maxLength: 6,
          autofocus: true,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(
            counterText: '',
            hintText: 'Enter 6-digit OTP',
            prefixIcon: Icon(Icons.lock_open, color: AppTheme.primaryColor),
          ),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 6,
          ),
        ),
        if (state.errorMessage != null) ...[
          const SizedBox(height: 10),
          Text(
            state.errorMessage!,
            style: const TextStyle(color: AppTheme.errorColor, fontSize: 13),
          ),
        ],
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            if (_otpController.text.length == 6) {
              notifier.verifyOtp(_otpController.text);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please enter all 6 digits')),
              );
            }
          },
          child: const Text('Verify & Proceed'),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: _resendCountdown == 0
                  ? () {
                      notifier.sendOtp(_phoneController.text);
                      _otpController.clear();
                    }
                  : null,
              child: Text(
                'Resend OTP',
                style: TextStyle(
                  color: _resendCountdown == 0
                      ? AppTheme.primaryColor
                      : AppTheme.textSecondaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (_resendCountdown > 0)
              Text(
                'in ${_resendCountdown}s',
                style: const TextStyle(color: AppTheme.textSecondaryColor),
              ),
          ],
        ),
      ],
    );
  }

  // ── LOADING STATE ─────────────────────────────────────────────────────────

  Widget _buildLoadingState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Column(
          children: [
            CircularProgressIndicator(color: AppTheme.primaryColor),
            SizedBox(height: 16),
            Text('Processing...', style: TextStyle(color: AppTheme.textSecondaryColor)),
          ],
        ),
      ),
    );
  }

  // ── SUCCESS STATE ──────────────────────────────────────────────────────────

  Widget _buildSuccessState() {
    // Automatically close the dialog after a brief success animation
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) Navigator.pop(context);
    });

    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Column(
          children: [
            Icon(Icons.check_circle_outline, color: AppTheme.primaryColor, size: 64),
            SizedBox(height: 16),
            Text(
              'Logged in successfully!',
              style: TextStyle(
                color: AppTheme.textPrimaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── ERROR STATE ────────────────────────────────────────────────────────────

  Widget _buildErrorState(PhoneAuthNotifier notifier, PhoneAuthState state) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          children: [
            const Icon(Icons.error_outline, color: AppTheme.errorColor, size: 48),
            const SizedBox(height: 12),
            Text(
              state.errorMessage ?? 'An error occurred during authentication.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.errorColor, fontSize: 14),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => notifier.reset(),
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}
