import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/care_artwork.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/section_heading.dart';
import '../../../core/widgets/service_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../bookings/domain/booking_cart.dart';
import '../data/mock_diagnostics.dart';
import '../domain/diagnostic_test.dart';

class ExplorePage extends ConsumerStatefulWidget {
  const ExplorePage({this.initialCategory, super.key});

  final String? initialCategory;

  @override
  ConsumerState<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends ConsumerState<ExplorePage> {
  final _searchController = TextEditingController();
  String _category = 'All';
  String _sort = 'Featured';
  DiagnosticBranch? _branch;

  @override
  void initState() {
    super.initState();
    _category = _validCategory(widget.initialCategory);
  }

  @override
  void didUpdateWidget(covariant ExplorePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCategory != oldWidget.initialCategory) {
      _category = _validCategory(widget.initialCategory);
    }
  }

  String _validCategory(String? value) =>
      value == 'Tests' || value == 'Packages' ? value! : 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _chooseBranch() async {
    final branchId = await context.push<String>('/branches');
    if (branchId == null || !mounted) return;
    _branch = ref
        .read(diagnosticBranchesProvider)
        .where((branch) => branch.id == branchId)
        .firstOrNull;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final tests = ref.watch(diagnosticTestsProvider);
    final query = _searchController.text.trim().toLowerCase();
    final filteredTests = tests.where((test) {
      final matchesCategory =
          _category == 'All' ||
          (_category == 'Packages' ? test.isPackage : !test.isPackage);
      final matchesQuery =
          query.isEmpty ||
          test.name.toLowerCase().contains(query) ||
          test.category.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
    if (_sort == 'Price: low to high') {
      filteredTests.sort((a, b) => a.priceRupees.compareTo(b.priceRupees));
    } else if (_sort == 'Name: A to Z') {
      filteredTests.sort((a, b) => a.name.compareTo(b.name));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore'),
        actions: [
          IconButton(
            tooltip: strings.bookingCart,
            onPressed: () => context.push('/booking-cart'),
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
          IconButton(
            tooltip: 'Choose a branch',
            onPressed: _chooseBranch,
            icon: const Icon(Icons.location_on_outlined),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        itemCount: 1 + filteredTests.length,
        itemBuilder: (context, index) {
          if (index > 0) {
            final test = filteredTests[index - 1];
            return ServiceCard(
              test: test,
              onTap: () => context.push('/test/${test.id}'),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DemoBanner(),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EXPLORE CARE',
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  color: AppColors.primary,
                                  letterSpacing: 1.2,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Find the right service.',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 6),
                          const Text('Browse our sample catalogue.'),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const SizedBox(
                      width: 95,
                      height: 110,
                      child: CareArtwork(
                        art: CareArt.lab,
                        background: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: 'Search diagnostic tests',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _chooseBranch,
                icon: const Icon(Icons.location_on_outlined),
                label: Text(_branch?.name ?? 'Choose a sample branch'),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                children: [
                  for (final category in ['All', 'Tests', 'Packages'])
                    ChoiceChip(
                      label: Text(category),
                      selected: _category == category,
                      onSelected: (_) {
                        setState(() => _category = category);
                        context.go(
                          category == 'All'
                              ? '/explore'
                              : '/explore?category=$category',
                        );
                      },
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Radiology and ECG are not available in this demo.',
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppColors.mutedInk),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _sort,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Sort sample services',
                ),
                items: const [
                  DropdownMenuItem(value: 'Featured', child: Text('Featured')),
                  DropdownMenuItem(
                    value: 'Price: low to high',
                    child: Text('Price: low to high'),
                  ),
                  DropdownMenuItem(
                    value: 'Name: A to Z',
                    child: Text('Name: A to Z'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _sort = value);
                },
              ),
              const SizedBox(height: 18),
              SectionHeading(
                title: _category == 'Packages'
                    ? 'Health packages'
                    : 'Diagnostic tests',
              ),
              const SizedBox(height: 10),
              if (filteredTests.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 36),
                  child: Center(
                    child: Text('No sample services match this search.'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class BranchSelectionPage extends ConsumerWidget {
  const BranchSelectionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branches = ref.watch(diagnosticBranchesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Choose a branch')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const DemoBanner(),
          const SizedBox(height: 16),
          for (final branch in branches)
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.location_on_outlined),
                ),
                title: Text(branch.name),
                subtitle: Text(
                  '${branch.addressLabel}\n${branch.servicesLabel}',
                ),
                isThreeLine: true,
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.pop(branch.id),
              ),
            ),
        ],
      ),
    );
  }
}

class TestDetailsPage extends ConsumerWidget {
  const TestDetailsPage({required this.testId, super.key});

  final String testId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final tests = ref.watch(diagnosticTestsProvider);
    DiagnosticTest? test;
    for (final candidate in tests) {
      if (candidate.id == testId) {
        test = candidate;
        break;
      }
    }

    if (test == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Service details')),
        body: const Center(child: Text('This sample service is unavailable.')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Service details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const DemoBanner(),
          const SizedBox(height: 20),
          SizedBox(
            height: 190,
            width: double.infinity,
            child: CareArtwork(
              art: test.isPackage ? CareArt.heart : CareArt.lab,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            test.category.toUpperCase(),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppColors.primary,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            test.name,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(test.description),
          const SizedBox(height: 20),
          const SectionHeading(title: 'What to know'),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _DetailRow(label: 'Preparation', value: test.preparation),
                  _DetailRow(
                    label: 'Sample turnaround',
                    value: test.turnaround,
                  ),
                  _DetailRow(
                    label: 'Sample price',
                    value: formatRupees(test.priceRupees),
                  ),
                  const _DetailRow(
                    label: 'Availability',
                    value: 'Sample branches only; not verified.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeading(title: 'Before you book'),
          const SizedBox(height: 8),
          const Text(
            'Preparation, availability and pricing shown here are sample content only. Confirm all details with the care team when real booking is available.',
          ),
          const SizedBox(height: 20),
          const SectionHeading(title: 'Frequently asked questions'),
          const SizedBox(height: 8),
          const Card(
            child: Column(
              children: [
                ExpansionTile(
                  title: Text('Are these prices and slots real?'),
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Text(
                        'No. Prices, branches and slots in this prototype are sample values and are not reserved.',
                      ),
                    ),
                  ],
                ),
                ExpansionTile(
                  title: Text('Where can I find preparation guidance?'),
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Text(
                        'This demo does not provide verified preparation or fasting instructions.',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeading(title: 'Explore more services'),
          const SizedBox(height: 10),
          for (final related
              in tests
                  .where(
                    (item) =>
                        item.id != test!.id && item.isPackage == test.isPackage,
                  )
                  .take(2))
            ServiceCard(
              test: related,
              onTap: () => context.push('/test/${related.id}'),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 10, 20, 12),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  ref.read(bookingCartProvider.notifier).addService(test!);
                  context.push('/booking-cart');
                },
                icon: const Icon(Icons.add_shopping_cart_rounded),
                label: Text(strings.addToCart),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton(
                onPressed: () {
                  ref.read(bookingCartProvider.notifier).addService(test!);
                  context.push('/booking/${test.id}');
                },
                child: const Text('Choose date and time'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
