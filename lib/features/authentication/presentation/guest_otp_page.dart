import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/demo_banner.dart';
import '../data/demo_access.dart';

class GuestOtpPage extends ConsumerStatefulWidget {
  const GuestOtpPage({super.key});

  @override
  ConsumerState<GuestOtpPage> createState() => _GuestOtpPageState();
}

class _GuestOtpPageState extends ConsumerState<GuestOtpPage> {
  final _phoneController = TextEditingController();
  String? _errorMessage;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _continue() {
    if (_phoneController.text.replaceAll(RegExp(r'\D'), '').length != 10) {
      setState(() => _errorMessage = 'Enter a 10-digit demo number.');
      return;
    }

    ref.read(demoAccessProvider.notifier).enterGuestPreview();
    context.go('/explore');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guest booking')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Start with a mobile number',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Text(
            'This prototype simulates the guest booking entry only. '
            'It does not send an OTP or verify a phone number.',
          ),
          const SizedBox(height: 20),
          const DemoBanner(),
          const SizedBox(height: 20),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            onChanged: (_) {
              if (_errorMessage != null) {
                setState(() => _errorMessage = null);
              }
            },
            decoration: InputDecoration(
              labelText: 'Demo mobile number',
              hintText: 'Use a non-real sample number',
              errorText: _errorMessage,
              prefixIcon: const Icon(Icons.phone_outlined),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _continue,
            child: const Text('Simulate OTP verification'),
          ),
          const SizedBox(height: 8),
          Text(
            'No number is saved or sent. Guest mode has no access to report '
            'history in this prototype.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
