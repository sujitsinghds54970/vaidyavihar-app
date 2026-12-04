import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/care_artwork.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/section_heading.dart';
import '../../../core/widgets/service_card.dart';
import '../../authentication/data/demo_access.dart';
import '../../bookings/data/mock_booking_repository.dart';
import '../../diagnostics/data/mock_diagnostics.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _hero = 0;

  @override
  Widget build(BuildContext context) {
    final bookings = ref.watch(mockBookingsProvider);
    final access = ref.watch(demoAccessProvider);
    final visibleBookings = access == DemoAccess.guestPreview
        ? bookings.where((booking) => booking.isGuestBooking).toList()
        : bookings;
    final tests = ref.watch(diagnosticTestsProvider);
    final packages = tests.where((test) => test.isPackage).toList();
    final nextBooking = visibleBookings.isEmpty ? null : visibleBookings.first;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'VaidyaVihar',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => context.push('/notifications'),
            icon: const Icon(
              Icons.notifications_none_rounded,
              semanticLabel: 'Notifications',
            ),
          ),
          IconButton(
            tooltip: 'Account',
            onPressed: () => context.go('/profile'),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          const DemoBanner(),
          const SizedBox(height: 22),
          Text(
            'GOOD DAY',
            style: theme.textTheme.labelMedium?.copyWith(
              color: AppColors.primary,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Care for every chapter.',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Explore a simpler way to plan your care.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.mutedInk,
            ),
          ),
          const SizedBox(height: 20),
          _HeroBanner(
            index: _hero,
            onPrevious: () => setState(() => _hero = (_hero + 1) % 2),
            onNext: () => setState(() => _hero = (_hero + 1) % 2),
            onAction: () => _hero == 0
                ? context.go('/explore')
                : context.push('/home-collection'),
          ),
          const SizedBox(height: 20),
          Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => context.go('/explore'),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.search_rounded, color: AppColors.primary),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text('Search tests, scans, health packages...'),
                    ),
                    Icon(Icons.arrow_forward_rounded, color: AppColors.primary),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 26),
          const SectionHeading(title: 'Find the care you need'),
          const SizedBox(height: 12),
          const _ServiceGrid(),
          const SizedBox(height: 26),
          SectionHeading(
            title: 'Health packages',
            actionLabel: 'See all',
            onAction: () => context.go('/explore?category=Packages'),
          ),
          const SizedBox(height: 10),
          if (packages.isEmpty)
            const Text('No sample packages are available.')
          else
            for (final package in packages)
              _PackageFeature(
                name: package.name,
                price: formatRupees(package.priceRupees),
                onTap: () => context.push('/test/${package.id}'),
                onBook: () => context.push('/booking/${package.id}'),
              ),
          const SizedBox(height: 24),
          const SectionHeading(title: 'Your next appointment'),
          const SizedBox(height: 10),
          if (nextBooking == null)
            const Card(
              child: ListTile(
                leading: Icon(Icons.event_busy_outlined),
                title: Text('No upcoming demo appointment'),
                subtitle: Text('Explore services to start a sample booking.'),
              ),
            )
          else
            Card(
              child: ListTile(
                onTap: () => context.push('/appointment/${nextBooking.id}'),
                leading: const CircleAvatar(
                  backgroundColor: AppColors.accent,
                  child: Icon(Icons.event_available_outlined),
                ),
                title: Text(nextBooking.testName),
                subtitle: Text(
                  '${nextBooking.dateLabel} · ${nextBooking.timeLabel}\n${nextBooking.branchName}\n${nextBooking.paymentComplete ? "Paid" : "Payment pending"} · sample',
                ),
                isThreeLine: true,
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
            ),
          const SizedBox(height: 24),
          SectionHeading(
            title: 'Popular in diagnostics',
            actionLabel: 'See all',
            onAction: () => context.go('/explore'),
          ),
          const SizedBox(height: 10),
          for (final test in tests.where((test) => !test.isPackage).take(3))
            ServiceCard(
              test: test,
              onTap: () => context.push('/test/${test.id}'),
            ),
          const SizedBox(height: 16),
          _PackageFeature(
            name: 'Sample collection at home',
            price: 'Explore the demo journey',
            art: CareArt.home,
            onTap: () => context.push('/home-collection'),
          ),
          const SizedBox(height: 24),
          const SectionHeading(title: 'Care, all in one place'),
          const SizedBox(height: 10),
          const Card(
            child: ListTile(
              leading: Icon(Icons.shield_outlined, color: AppColors.primary),
              title: Text('Designed around your care'),
              subtitle: Text(
                'Explore services, appointments and report access in one demo.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => context.go('/records'),
            icon: const Icon(Icons.folder_open_outlined),
            label: const Text('Explore report access'),
          ),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.index,
    required this.onPrevious,
    required this.onNext,
    required this.onAction,
  });

  final int index;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.navy, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      index == 0 ? 'YOUR CARE, SIMPLIFIED' : 'CARE AT HOME',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.gold,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      index == 0
                          ? 'Your health,\nour priority.'
                          : 'Care comes\ncloser to you.',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      index == 0
                          ? 'Discover sample diagnostic services and plan your visit.'
                          : 'Explore how home collection works in this demo.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 95,
                height: 110,
                child: CareArtwork(
                  art: index == 0 ? CareArt.family : CareArt.home,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          FilledButton.tonal(
            onPressed: onAction,
            child: Text(
              index == 0 ? 'Explore services' : 'Explore home collection',
            ),
          ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 4,
            children: [
              Text(
                'Featured ${index + 1} of 2',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              for (var dot = 0; dot < 2; dot++)
                Container(
                  margin: const EdgeInsets.only(right: 4),
                  width: dot == index ? 14 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: dot == index ? AppColors.gold : Colors.white54,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              IconButton(
                tooltip: 'Previous featured banner',
                onPressed: onPrevious,
                color: Colors.white,
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              IconButton(
                tooltip: 'Next featured banner',
                onPressed: onNext,
                color: Colors.white,
                icon: const Icon(Icons.arrow_forward_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ServiceGrid extends StatelessWidget {
  const _ServiceGrid();

  @override
  Widget build(BuildContext context) {
    const services = [
      ('Lab tests', CareArt.lab, 'Tests'),
      ('X-ray', CareArt.scan, ''),
      ('Ultrasound', CareArt.scan, ''),
      ('CT scan', CareArt.scan, ''),
      ('MRI', CareArt.scan, ''),
      ('Health packages', CareArt.heart, 'Packages'),
      ('Home collection', CareArt.home, 'home'),
      ('ECG', CareArt.heart, ''),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 500 ? 4 : 2;
        final width = (constraints.maxWidth - 12 * (columns - 1)) / columns;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final service in services)
              SizedBox(
                width: width,
                child: Material(
                  key: ValueKey('service-${service.$1}'),
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      if (service.$3 == 'home') {
                        context.push('/home-collection');
                      } else if (service.$3.isNotEmpty) {
                        context.go('/explore?category=${service.$3}');
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${service.$1} is not available in this demo.',
                            ),
                          ),
                        );
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 80,
                            width: double.infinity,
                            child: CareArtwork(art: service.$2),
                          ),
                          const SizedBox(height: 9),
                          Text(
                            service.$1,
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            service.$3.isEmpty
                                ? 'Not available in demo'
                                : 'Explore demo',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.mutedInk),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _PackageFeature extends StatelessWidget {
  const _PackageFeature({
    required this.name,
    required this.price,
    required this.onTap,
    this.onBook,
    this.art = CareArt.heart,
  });

  final String name;
  final String price;
  final VoidCallback onTap;
  final VoidCallback? onBook;
  final CareArt art;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              SizedBox(width: 82, height: 100, child: CareArtwork(art: art)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      art == CareArt.home ? 'AT HOME' : 'SAMPLE PACKAGE',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.primary,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      name,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      art == CareArt.home ? price : '$price · sample price',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 4,
                      children: [
                        TextButton(
                          onPressed: onTap,
                          child: const Text('Details'),
                        ),
                        if (onBook != null)
                          TextButton(
                            onPressed: onBook,
                            child: const Text('Book demo'),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
