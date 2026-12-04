import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/demo_banner.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          DemoBanner(),
          SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.info_outline_rounded),
              title: Text('Sample reminder'),
              subtitle: Text(
                'Notifications are previews only. No message has been sent.',
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.event_available_outlined),
              title: Text('Appointment status'),
              subtitle: Text('Example status update · demo data'),
            ),
          ),
        ],
      ),
    );
  }
}

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help and support')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const DemoBanner(),
          const SizedBox(height: 16),
          Text(
            'How can we help?',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Text(
            'Support channels are not connected in this local prototype.',
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              leading: Icon(Icons.event_note_outlined),
              title: Text('Bookings and appointments'),
              subtitle: Text('Sample help topic'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.description_outlined),
              title: Text('Reports and records'),
              subtitle: Text('Sample help topic'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.payments_outlined),
              title: Text('Payments and refunds'),
              subtitle: Text('Sample help topic'),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('No support request was submitted.'),
              ),
            ),
            icon: const Icon(Icons.chat_bubble_outline_rounded),
            label: const Text('Contact support · demo'),
          ),
        ],
      ),
    );
  }
}
