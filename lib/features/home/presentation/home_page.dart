import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/config/mobile_app_configuration.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/care_artwork.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/section_heading.dart';
import '../../../core/widgets/service_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../authentication/data/demo_access.dart';
import '../../bookings/data/api_booking_repository.dart';
import '../../bookings/data/pending_booking_recovery_provider.dart';
import '../../bookings/presentation/booking_status_presentation.dart';
import '../../diagnostics/data/diagnostic_repositories.dart';
import '../../diagnostics/domain/diagnostic_test.dart';
import '../../notifications/data/notification_providers.dart';
import '../../advertising/data/advertising_repository.dart';
import '../../advertising/presentation/advertising_home_section.dart';
import '../../bookings/domain/booking_cart.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _hero = 0;

  @override
  Widget build(BuildContext context) {
    final selectedBranchId = ref.watch(bookingCartProvider).branchId;
    final advertisingState = ref.watch(
      advertisingManifestProvider(selectedBranchId ?? ''),
    );
    final liveConfiguration = AppEnvironment.liveApiEnabled
        ? ref.watch(mobileAppConfigurationProvider).asData?.value
        : null;
    final bookingsEnabled =
        AppEnvironment.demoMode || liveConfiguration?.bookingsEnabled == true;
    final paymentsEnabled =
        AppEnvironment.demoMode || liveConfiguration?.paymentsEnabled == true;
    final reportsEnabled =
        AppEnvironment.demoMode || liveConfiguration?.reportsEnabled == true;
    final bookingsState = ref.watch(liveBookingsProvider);
    final bookings = bookingsState.asData?.value ?? const [];
    final bookingRecoveryState = ref.watch(pendingBookingRecoveryProvider);
    final pendingRecovery = bookingRecoveryState.asData?.value;
    final access = ref.watch(demoAccessProvider);
    final unreadCount =
        AppEnvironment.demoMode && access == DemoAccess.patientPreview
        ? ref.watch(unreadNotificationCountProvider).asData?.value ?? 0
        : 0;
    final strings = AppLocalizations.of(context);
    final visibleBookings =
        AppEnvironment.demoMode && access == DemoAccess.guestPreview
        ? bookings.where((booking) => booking.isGuestBooking).toList()
        : bookings;
    final testsState = ref.watch(diagnosticTestsProvider);
    final tests = testsState.asData?.value ?? const [];
    final branches =
        ref.watch(diagnosticBranchesProvider).asData?.value ?? const [];
    final supportsHomeCollection =
        tests.any((test) => test.supportsHomeCollection) ||
        branches.any((branch) => branch.supportsHomeCollection);
    final packages = tests.where((test) => test.isPackage).toList();
    final today = DateUtils.dateOnly(DateTime.now());
    final upcomingBookings =
        visibleBookings
            .where(
              (booking) =>
                  booking.appointmentDate == null ||
                  !DateUtils.dateOnly(booking.appointmentDate!).isBefore(today),
            )
            .toList()
          ..sort((first, second) {
            final firstDate = first.appointmentDate;
            final secondDate = second.appointmentDate;
            if (firstDate == null) return secondDate == null ? 0 : 1;
            if (secondDate == null) return -1;
            return firstDate.compareTo(secondDate);
          });
    final nextBooking = upcomingBookings.firstOrNull;
    final bookingsFailure = bookingsState.error;
    final authenticationRequired =
        bookingsFailure is AppFailure &&
        bookingsFailure.code == 'authentication_required';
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
            tooltip: strings.notifications,
            onPressed: () => context.push('/notifications'),
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text(unreadCount > 99 ? '99+' : '$unreadCount'),
              child: Icon(
                Icons.notifications_none_rounded,
                semanticLabel: strings.notifications,
              ),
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
          if (AppEnvironment.demoMode) const DemoBanner(),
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
          if (AppEnvironment.demoMode)
            _HeroBanner(
              index: _hero,
              onPrevious: () => setState(() => _hero = (_hero + 1) % 2),
              onNext: () => setState(() => _hero = (_hero + 1) % 2),
              onAction: () => _hero == 0
                  ? context.go('/explore')
                  : context.push('/home-collection'),
            )
          else
            _LiveServicesBanner(
              configuration: liveConfiguration,
              onAction: () => context.go('/explore'),
            ),
          advertisingState.when(
            loading: () => const SizedBox.shrink(),
            error: (_, _) => const SizedBox.shrink(),
            data: (manifest) => AdvertisingHomeSection(
              manifest: manifest,
              branchId: selectedBranchId,
            ),
          ),
          if (!AppEnvironment.demoMode &&
              liveConfiguration?.announcements.isNotEmpty == true)
            for (final announcement in liveConfiguration!.announcements)
              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.campaign_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    announcement['title'] is String
                        ? announcement['title']! as String
                        : 'Announcement',
                  ),
                  subtitle: Text(
                    announcement['body'] is String
                        ? announcement['body']! as String
                        : announcement['message'] is String
                        ? announcement['message']! as String
                        : '',
                  ),
                ),
              ),
          if (!AppEnvironment.demoMode &&
              liveConfiguration?.promotions.isNotEmpty == true)
            for (final promotion in liveConfiguration!.promotions)
              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.local_offer_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    promotion['title'] is String
                        ? promotion['title']! as String
                        : 'Promotion',
                  ),
                  subtitle: Text(
                    promotion['body'] is String
                        ? promotion['body']! as String
                        : promotion['message'] is String
                        ? promotion['message']! as String
                        : '',
                  ),
                ),
              ),
          const SizedBox(height: 20),
          Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: bookingsEnabled ? () => context.go('/explore') : null,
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
          SectionHeading(
            title: AppEnvironment.demoMode
                ? 'Find the care you need'
                : 'Explore available services',
          ),
          const SizedBox(height: 12),
          _ServiceGrid(
            tests: tests,
            supportsHomeCollection:
                AppEnvironment.demoMode || supportsHomeCollection,
          ),
          const SizedBox(height: 26),
          SectionHeading(
            title: 'Health packages',
            actionLabel: 'See all',
            onAction: () => context.go('/explore?category=Packages'),
          ),
          const SizedBox(height: 10),
          if (testsState.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (testsState.hasError)
            const Text('Health packages could not be loaded.')
          else if (packages.isEmpty)
            Text(
              AppEnvironment.demoMode
                  ? 'No sample packages are available.'
                  : 'No health packages are available at this branch.',
            )
          else
            for (final package in packages)
              _PackageFeature(
                name: package.name,
                price: formatRupees(package.priceRupees),
                onTap: () => context.push('/test/${package.id}'),
                onBook: () => context.push('/booking/${package.id}'),
              ),
          const SizedBox(height: 24),
          if (bookingRecoveryState.hasError || pendingRecovery != null)
            Card(
              child: ListTile(
                leading: const Icon(Icons.sync_problem_outlined),
                title: Text(
                  bookingRecoveryState.hasError
                      ? 'Booking request needs attention'
                      : pendingRecovery!.canRetry
                      ? 'Booking outcome not yet known'
                      : 'Saved booking needs its original account',
                ),
                subtitle: Text(
                  bookingRecoveryState.hasError
                      ? 'Do not create another booking until this saved request is resolved.'
                      : 'Recover the saved request without changing its idempotency key.',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.go('/booking-recovery'),
              ),
            ),
          if (bookingRecoveryState.hasError || pendingRecovery != null)
            const SizedBox(height: 12),
          const SectionHeading(title: 'Your next appointment'),
          const SizedBox(height: 10),
          if (bookingsState.hasError)
            Card(
              child: ListTile(
                leading: Icon(
                  authenticationRequired
                      ? Icons.lock_outline
                      : Icons.cloud_off_outlined,
                ),
                title: Text(
                  authenticationRequired
                      ? 'Sign in to view bookings'
                      : strings.serviceUnavailable,
                ),
                subtitle: Text(
                  authenticationRequired
                      ? 'Your bookings are available after sign-in.'
                      : 'Your booking history could not be loaded.',
                ),
                trailing: authenticationRequired
                    ? const Icon(Icons.chevron_right_rounded)
                    : IconButton(
                        tooltip: strings.retry,
                        onPressed: () => ref.invalidate(liveBookingsProvider),
                        icon: const Icon(Icons.refresh_rounded),
                      ),
                onTap: authenticationRequired
                    ? () => context.go('/patient-login')
                    : null,
              ),
            )
          else if (bookingsState.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (nextBooking == null)
            const Card(
              child: ListTile(
                leading: Icon(Icons.event_busy_outlined),
                title: Text('No upcoming appointment'),
                subtitle: Text('Explore services to request a booking.'),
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
                  '${nextBooking.dateLabel} · ${nextBooking.timeLabel}\n'
                  '${patientFacingBookingBranch(strings, nextBooking, branches)}\n'
                  '${patientFacingBookingStatus(strings, nextBooking)}',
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
          if (testsState.hasError)
            const Text('Diagnostic services could not be loaded.')
          else if (testsState.isLoading)
            const Center(child: CircularProgressIndicator())
          else
            for (final test in tests.where((test) => !test.isPackage).take(3))
              ServiceCard(
                test: test,
                onTap: () => context.push('/test/${test.id}'),
              ),
          const SizedBox(height: 16),
          if (AppEnvironment.demoMode || supportsHomeCollection)
            _PackageFeature(
              name: 'Sample collection at home',
              price: AppEnvironment.demoMode
                  ? 'Explore the demo journey'
                  : 'View collection options',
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
                AppEnvironment.demoMode
                    ? 'Explore services, appointments and report access in one demo.'
                    : 'Find services, review booking requests and track updates here.',
              ),
            ),
          ),
          const SizedBox(height: 18),
          const SectionHeading(title: 'Payments and health records'),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: const Text('Payments and invoices'),
              subtitle: Text(
                AppEnvironment.demoMode
                    ? 'Sample financial activity only. No payment is processed.'
                    : AppEnvironment.financialHistoryApiEnabled
                    ? 'View available payment history and invoices. Checkout is not enabled.'
                    : 'Payment history is unavailable until its patient API contract is approved.',
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap:
                  AppEnvironment.demoMode ||
                      (paymentsEnabled &&
                          AppEnvironment.financialHistoryApiEnabled)
                  ? () => context.push('/billing')
                  : null,
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.folder_open_outlined),
              title: const Text('Reports and health records'),
              subtitle: Text(
                AppEnvironment.demoMode
                    ? 'Sample records only. No clinical result is provided.'
                    : AppEnvironment.reportsApiEnabled
                    ? 'Only verified and released reports are shown.'
                    : 'Patient-scoped report access is not enabled yet.',
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap:
                  AppEnvironment.demoMode ||
                      (reportsEnabled && AppEnvironment.reportsApiEnabled)
                  ? () => context.go('/records')
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () =>
                context.go(AppEnvironment.demoMode ? '/records' : '/activity'),
            icon: Icon(
              AppEnvironment.demoMode
                  ? Icons.folder_open_outlined
                  : Icons.event_note_outlined,
            ),
            label: Text(
              AppEnvironment.demoMode
                  ? 'Explore report access'
                  : 'View booking activity',
            ),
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
    final isDemo = AppEnvironment.demoMode;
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
                          ? isDemo
                                ? 'Discover sample diagnostic services and plan your visit.'
                                : 'Browse diagnostic services available at your chosen branch.'
                          : isDemo
                          ? 'Explore how home collection works in this demo.'
                          : 'Review home collection options and branch availability.',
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

class _LiveServicesBanner extends StatelessWidget {
  const _LiveServicesBanner({required this.onAction, this.configuration});

  final VoidCallback onAction;
  final MobileAppConfiguration? configuration;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final banners = configuration?.banners ?? const [];
    final banner = banners.isEmpty ? null : banners.first;
    final title = banner?['title'];
    final body = banner?['body'] ?? banner?['message'];
    final actionLabel = banner?['action_label'] ?? banner?['actionLabel'];
    final strings = AppLocalizations.of(context);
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
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.servicesBannerEyebrow,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.gold,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  title is String && title.trim().isNotEmpty
                      ? title
                      : strings.servicesBannerTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  body is String && body.trim().isNotEmpty
                      ? body
                      : strings.servicesBannerBody,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.tonal(
                  onPressed: onAction,
                  child: Text(
                    actionLabel is String && actionLabel.trim().isNotEmpty
                        ? actionLabel
                        : strings.browseServices,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const SizedBox(
            width: 76,
            height: 92,
            child: CareArtwork(art: CareArt.lab),
          ),
        ],
      ),
    );
  }
}

class _ServiceGrid extends StatelessWidget {
  const _ServiceGrid({
    required this.tests,
    required this.supportsHomeCollection,
  });

  final List<DiagnosticTest> tests;
  final bool supportsHomeCollection;

  @override
  Widget build(BuildContext context) {
    final List<
      ({
        String name,
        CareArt art,
        String category,
        String query,
        String destination,
      })
    >
    services = [];
    if (AppEnvironment.demoMode) {
      services.addAll(const [
        (
          name: 'Lab tests',
          art: CareArt.lab,
          category: 'Tests',
          query: '',
          destination: 'catalog',
        ),
        (
          name: 'X-ray',
          art: CareArt.scan,
          category: 'Tests',
          query: 'x-ray',
          destination: 'catalog',
        ),
        (
          name: 'Ultrasound',
          art: CareArt.scan,
          category: 'Tests',
          query: 'ultrasound',
          destination: 'catalog',
        ),
        (
          name: 'CT scan',
          art: CareArt.scan,
          category: 'Tests',
          query: 'CT',
          destination: 'catalog',
        ),
        (
          name: 'MRI',
          art: CareArt.scan,
          category: 'Tests',
          query: 'MRI',
          destination: 'catalog',
        ),
        (
          name: 'Health packages',
          art: CareArt.heart,
          category: 'Packages',
          query: '',
          destination: 'catalog',
        ),
      ]);
    } else {
      final categories =
          tests
              .where(
                (test) => !test.isPackage && test.category.trim().isNotEmpty,
              )
              .map((test) => test.category.trim())
              .toSet()
              .toList()
            ..sort(
              (first, second) =>
                  first.toLowerCase().compareTo(second.toLowerCase()),
            );
      for (final category in categories) {
        services.add((
          name: category,
          art: CareArt.lab,
          category: 'Tests',
          query: category,
          destination: 'catalog',
        ));
      }
    }
    if (supportsHomeCollection) {
      services.add((
        name: 'Home collection',
        art: CareArt.home,
        category: '',
        query: '',
        destination: 'home',
      ));
    }
    services.addAll([
      (
        name: 'Branches',
        art: CareArt.scan,
        category: '',
        query: '',
        destination: 'branches',
      ),
    ]);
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
                  key: ValueKey('service-${service.name}'),
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      if (AppEnvironment.demoMode &&
                          service.destination == 'catalog' &&
                          service.query.isNotEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${service.name} is not available in this demo.',
                            ),
                          ),
                        );
                        return;
                      }
                      if (service.destination == 'home') {
                        context.push('/home-collection');
                      } else if (service.destination == 'branches') {
                        context.push('/branches');
                      } else {
                        context.go(
                          Uri(
                            path: '/explore',
                            queryParameters: {
                              'category': service.category,
                              if (service.query.isNotEmpty)
                                'search': service.query,
                            },
                          ).toString(),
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
                            child: CareArtwork(art: service.art),
                          ),
                          const SizedBox(height: 9),
                          Text(
                            service.name,
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            AppEnvironment.demoMode
                                ? service.query.isEmpty
                                      ? 'Explore demo'
                                      : 'Not available in demo'
                                : service.destination == 'home'
                                ? 'View options'
                                : service.destination == 'branches'
                                ? 'Find a location'
                                : 'Browse catalog',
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
                      art == CareArt.home
                          ? 'AT HOME'
                          : AppEnvironment.demoMode
                          ? 'SAMPLE PACKAGE'
                          : 'HEALTH PACKAGE',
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
                      art == CareArt.home || !AppEnvironment.demoMode
                          ? price
                          : '$price · sample price',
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
                            child: Text(
                              AppEnvironment.demoMode
                                  ? 'Book demo'
                                  : 'Book now',
                            ),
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
