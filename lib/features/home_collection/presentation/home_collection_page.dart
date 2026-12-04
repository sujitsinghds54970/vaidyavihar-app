import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/demo_banner.dart';

class HomeCollectionPage extends StatelessWidget {
  const HomeCollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home sample collection')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const DemoBanner(),
          const SizedBox(height: 20),
          Text(
            'Care, collected at home',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Text(
            'Choose eligible tests, then select Home collection in the booking '
            'flow. Serviceability, address, timing, and fees here are examples.',
          ),
          const SizedBox(height: 20),
          const _CollectionStep(
            icon: Icons.search_rounded,
            title: 'Choose a test',
            subtitle: 'Browse the sample diagnostic catalogue.',
          ),
          const _CollectionStep(
            icon: Icons.location_on_outlined,
            title: 'Check service area',
            subtitle:
                'Real address and serviceability checks are not connected.',
          ),
          const _CollectionStep(
            icon: Icons.event_outlined,
            title: 'Select a collection slot',
            subtitle: 'Sample slots are not reserved.',
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () => context.go('/explore'),
            child: const Text('Browse sample tests'),
          ),
        ],
      ),
    );
  }
}

class _CollectionStep extends StatelessWidget {
  const _CollectionStep({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(child: Icon(icon)),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}
