import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/localization/api_failure_localizer.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../l10n/app_localizations.dart';
import '../data/authentication_providers.dart';
import '../data/demo_access.dart';

class GuestOtpPage extends ConsumerStatefulWidget {
  const GuestOtpPage({super.key});

  @override
  ConsumerState<GuestOtpPage> createState() => _GuestOtpPageState();
}

class _GuestOtpPageState extends ConsumerState<GuestOtpPage> {
  final _phoneController = TextEditingController();
  final _codeController = TextEditingController();
  String? _challengeId;
  DateTime? _challengeExpiresAt;
  String? _errorMessage;
  bool _isBusy = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _requestOtp() async {
    final strings = AppLocalizations.of(context);
    final phone = _phoneController.text.replaceAll(RegExp(r'\D'), '');
    if (phone.length != 10) {
      setState(() => _errorMessage = strings.validMobileNumber);
      return;
    }
    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });
    try {
      final challenge = await ref
          .read(authenticationSessionProvider)
          .requestGuestOtp('+91$phone');
      if (!mounted) return;
      setState(() {
        _challengeId = challenge.challengeId;
        _challengeExpiresAt = challenge.expiresAt;
      });
    } on AppFailure catch (failure) {
      if (mounted) {
        setState(() => _errorMessage = localizeApiFailure(strings, failure));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = strings.otpRequestFailed);
      }
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _verifyOtp() async {
    final strings = AppLocalizations.of(context);
    final challengeId = _challengeId;
    if (challengeId == null) {
      setState(() => _errorMessage = strings.requestCodeFirst);
      return;
    }
    if (_challengeExpiresAt != null &&
        DateTime.now().isAfter(_challengeExpiresAt!)) {
      setState(() => _errorMessage = strings.codeExpired);
      return;
    }
    final code = _codeController.text.trim();
    if (!RegExp(r'^\d{6}$').hasMatch(code)) {
      setState(() => _errorMessage = strings.validVerificationCode);
      return;
    }
    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });
    try {
      await ref
          .read(authenticationSessionProvider)
          .verifyGuestOtp(challengeId: challengeId, code: code);
      if (!mounted) return;
      _codeController.clear();
      ref.read(demoAccessProvider.notifier).enterGuestPreview();
      context.go('/explore');
    } on AppFailure catch (failure) {
      if (mounted) {
        setState(() => _errorMessage = localizeApiFailure(strings, failure));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = strings.otpVerificationFailed);
      }
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  void _continueAsDemo() {
    ref.read(demoAccessProvider.notifier).enterGuestPreview();
    context.go('/explore');
  }

  @override
  Widget build(BuildContext context) {
    final demoMode = AppEnvironment.demoMode;
    final strings = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.continueAsGuest)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            demoMode ? strings.exploreAsGuest : strings.verifyMobileNumber,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            demoMode
                ? strings.guestDemoExplanation
                : strings.guestOtpExplanation,
          ),
          const SizedBox(height: 20),
          if (demoMode) ...[
            const DemoBanner(),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _continueAsDemo,
              child: Text(strings.continueToGuestDemo),
            ),
            const SizedBox(height: 8),
            Text(
              strings.guestDemoPrivacy,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ] else ...[
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              enabled: !_isBusy && _challengeId == null,
              decoration: InputDecoration(
                labelText: strings.mobileNumberLabel,
                prefixText: '+91 ',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
            ),
            if (_challengeId == null)
              FilledButton(
                onPressed: _isBusy ? null : _requestOtp,
                child: Text(strings.sendVerificationCode),
              )
            else ...[
              TextField(
                controller: _codeController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: strings.verificationCodeLabel,
                  prefixIcon: Icon(Icons.password_outlined),
                ),
              ),
              if (_challengeExpiresAt != null)
                Text(
                  strings.otpExpiresAt(
                    '${_challengeExpiresAt!.toLocal().hour.toString().padLeft(2, '0')}:'
                    '${_challengeExpiresAt!.toLocal().minute.toString().padLeft(2, '0')}',
                  ),
                ),
              FilledButton(
                onPressed: _isBusy ? null : _verifyOtp,
                child: Text(strings.verifyAndContinue),
              ),
              TextButton(
                onPressed: _isBusy ? null : _requestOtp,
                child: Text(strings.resendVerificationCode),
              ),
              TextButton(
                onPressed: _isBusy
                    ? null
                    : () => setState(() {
                        _challengeId = null;
                        _challengeExpiresAt = null;
                        _codeController.clear();
                      }),
                child: Text(strings.useDifferentNumber),
              ),
            ],
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (_isBusy) const Center(child: CircularProgressIndicator()),
          ],
        ],
      ),
    );
  }
}
