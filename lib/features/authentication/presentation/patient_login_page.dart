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

class PatientLoginPage extends ConsumerStatefulWidget {
  const PatientLoginPage({super.key});

  @override
  ConsumerState<PatientLoginPage> createState() => _PatientLoginPageState();
}

class _PatientLoginPageState extends ConsumerState<PatientLoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _patientIdController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _patientIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!_formKey.currentState!.validate()) return;
    final strings = AppLocalizations.of(context);
    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      await ref
          .read(authenticationSessionProvider)
          .signInWithPatientId(
            patientId: _patientIdController.text.trim(),
            password: _passwordController.text,
          );
      if (!mounted) return;
      _passwordController.clear();
      context.go('/home');
    } on AppFailure catch (failure) {
      if (mounted) {
        setState(() => _errorMessage = localizeApiFailure(strings, failure));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = strings.signInUnavailable);
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final demoMode = AppEnvironment.demoMode;
    final strings = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.patientSignIn)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            strings.patientWelcomeBack,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            strings.patientLoginDescription,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          if (demoMode) ...[const SizedBox(height: 20), const DemoBanner()],
          const SizedBox(height: 24),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _patientIdController,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.username],
                  decoration: InputDecoration(
                    labelText: strings.patientIdLabel,
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? strings.patientIdRequired
                      : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  autofillHints: const [AutofillHints.password],
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) {
                    if (AppEnvironment.liveApiEnabled && !_isSubmitting) {
                      _signIn();
                    }
                  },
                  decoration: InputDecoration(
                    labelText: strings.passwordLabel,
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      tooltip: _isPasswordVisible
                          ? strings.hidePassword
                          : strings.showPassword,
                      onPressed: () => setState(
                        () => _isPasswordVisible = !_isPasswordVisible,
                      ),
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? strings.passwordRequired
                      : null,
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      _errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: AppEnvironment.liveApiEnabled && !_isSubmitting
                        ? _signIn
                        : null,
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(strings.signIn),
                  ),
                ),
              ],
            ),
          ),
          if (!AppEnvironment.liveApiEnabled) ...[
            const SizedBox(height: 10),
            Text(
              strings.liveSignInDisabled,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          if (demoMode) ...[
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () {
                ref.read(demoAccessProvider.notifier).enterPatientPreview();
                context.go('/home');
              },
              child: Text(strings.previewSamplePatientApp),
            ),
          ],
          TextButton(
            onPressed: () => context.go('/guest-otp'),
            child: Text(strings.continueAsGuest),
          ),
        ],
      ),
    );
  }
}
