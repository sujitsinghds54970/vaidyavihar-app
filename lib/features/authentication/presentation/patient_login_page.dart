import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/demo_banner.dart';
import '../data/demo_access.dart';

class PatientLoginPage extends ConsumerWidget {
  const PatientLoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Patient sign in')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Welcome back',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            'Patient ID and password sign-in will be enabled after the '
            'backend security review.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          const DemoBanner(),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {
              ref.read(demoAccessProvider.notifier).enterPatientPreview();
              context.go('/home');
            },
            child: const Text('Preview the sample patient app'),
          ),
          TextButton(
            onPressed: () => context.go('/guest-otp'),
            child: const Text('Book as a guest instead'),
          ),
        ],
      ),
    );
  }
}
