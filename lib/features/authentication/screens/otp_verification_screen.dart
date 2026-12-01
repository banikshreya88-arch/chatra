import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/chatra_colors.dart';
import '../../../providers/app_providers.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget {
  final String verificationId;
  final String phone;

  const OtpVerificationScreen({
    super.key,
    required this.verificationId,
    required this.phone,
  });

  @override
  ConsumerState<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  final _otpController = TextEditingController();
  bool _verifying = false;

  Future<void> _verify() async {
    final code = _otpController.text.trim();
    if (code.length != 6) return;
    setState(() => _verifying = true);
    try {
      final cred = await ref.read(authRepositoryProvider).signInWithOtp(
            verificationId: widget.verificationId,
            smsCode: code,
          );
      final uid = cred.user?.uid;
      if (uid != null) {
        final existing = await ref.read(authRepositoryProvider).getUserProfile(uid);
        if (!mounted) return;
        context.go(existing == null ? '/profile-setup' : '/chats');
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _verifying = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Invalid OTP: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Enter the 6-digit code sent to ${widget.phone}'),
            const SizedBox(height: 20),
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(
                labelText: '6-Digit OTP',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _verifying ? null : _verify,
              style: FilledButton.styleFrom(
                backgroundColor: ChatraColors.neonPurple,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _verifying
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Verify & Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
