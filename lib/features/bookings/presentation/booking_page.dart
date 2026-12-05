import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/widgets/care_artwork.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../l10n/app_localizations.dart';
import '../../authentication/data/demo_access.dart';
import '../../bookings/data/mock_booking_repository.dart';
import '../../bookings/domain/booking_cart.dart';
import '../../bookings/domain/mock_booking.dart';
import '../../diagnostics/data/mock_diagnostics.dart';

class BookingCartPage extends ConsumerWidget {
  const BookingCartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final cart = ref.watch(bookingCartProvider);

    return Scaffold(
      appBar: AppBar(title: Text(strings.bookingCart)),
      body: cart.items.isEmpty
          ? ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const DemoBanner(),
                const SizedBox(height: 32),
                const Icon(Icons.shopping_bag_outlined, size: 52),
                const SizedBox(height: 12),
                Text(
                  strings.cartEmpty,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(strings.cartEmptyHint, textAlign: TextAlign.center),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => context.go('/explore'),
                  child: Text(strings.continueShopping),
                ),
              ],
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              children: [
                const DemoBanner(),
                const SizedBox(height: 18),
                Text(
                  strings.selectedServices,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                for (final service in cart.items)
                  Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      title: Text(service.name),
                      subtitle: Text('${service.category} · sample price'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            formatRupees(service.priceRupees),
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          IconButton(
                            tooltip: strings.removeFromCart,
                            onPressed: () => ref
                                .read(bookingCartProvider.notifier)
                                .removeService(service.id),
                            icon: const Icon(Icons.delete_outline_rounded),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                _PriceBreakdown(
                  subtotalRupees: cart.subtotalRupees,
                  collectionFeeRupees: cart.collectionFeeRupees,
                  totalRupees: cart.totalRupees,
                ),
                const SizedBox(height: 18),
                OutlinedButton.icon(
                  onPressed: () => context.go('/explore'),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(strings.continueShopping),
                ),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: () =>
                      context.push('/booking/${cart.items.first.id}'),
                  child: Text(strings.continueToSchedule),
                ),
              ],
            ),
    );
  }
}

class BookingPage extends ConsumerStatefulWidget {
  const BookingPage({required this.testId, super.key});

  final String testId;

  @override
  ConsumerState<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends ConsumerState<BookingPage> {
  late final TextEditingController _addressController;
  late final TextEditingController _pincodeController;

  @override
  void initState() {
    super.initState();
    final cart = ref.read(bookingCartProvider);
    _addressController = TextEditingController(text: cart.address);
    _pincodeController = TextEditingController(text: cart.pincode);
  }

  @override
  void dispose() {
    _addressController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  void _continueToReview(BookingCartState cart) {
    final strings = AppLocalizations.of(context);
    if (cart.items.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(strings.addServiceFirst)));
      return;
    }
    final branches = ref.read(diagnosticBranchesProvider);
    final selectedBranch =
        branches.where((branch) => branch.id == cart.branchId).firstOrNull ??
        branches.firstOrNull;
    if (cart.collectionMode == CollectionMode.home &&
        selectedBranch?.supportsHomeCollection != true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(strings.homeCollectionUnavailableAtBranch)),
      );
      return;
    }
    if (cart.collectionMode == CollectionMode.home) {
      if (cart.address.trim().isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(strings.addressRequired)));
        return;
      }
      if (!RegExp(r'^\d{6}$').hasMatch(cart.pincode.trim())) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(strings.pincodeInvalid)));
        return;
      }
    }
    final cartController = ref.read(bookingCartProvider.notifier);
    if (cart.branchId == null && selectedBranch != null) {
      cartController.selectBranch(selectedBranch.id);
    }
    if (cart.appointmentDate == null) {
      cartController.selectDate(DateTime.now().add(const Duration(days: 1)));
    }
    context.push('/booking-review');
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final cart = ref.watch(bookingCartProvider);
    final branches = ref.watch(diagnosticBranchesProvider);
    if (cart.items.isEmpty || branches.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.continueToSchedule)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(strings.addServiceFirst, textAlign: TextAlign.center),
          ),
        ),
      );
    }

    final branch = branches.firstWhere(
      (item) => item.id == cart.branchId,
      orElse: () => branches.first,
    );
    final localizations = MaterialLocalizations.of(context);
    final today = DateTime.now();
    final dates = [
      for (var day = 1; day <= 4; day++)
        DateTime(today.year, today.month, today.day + day),
    ];
    final selectedDate = cart.appointmentDate ?? dates.first;

    return Scaffold(
      appBar: AppBar(title: Text(strings.continueToSchedule)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          const DemoBanner(),
          const SizedBox(height: 18),
          Text(
            strings.selectedServices,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          for (final service in cart.items)
            Card(
              child: ListTile(
                title: Text(service.name),
                subtitle: Text(formatRupees(service.priceRupees)),
                trailing: IconButton(
                  tooltip: strings.removeFromCart,
                  onPressed: () => ref
                      .read(bookingCartProvider.notifier)
                      .removeService(service.id),
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
              ),
            ),
          const SizedBox(height: 14),
          Text(
            strings.chooseBranch,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: branch.id,
            isExpanded: true,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.location_on_outlined),
              labelText: strings.branch,
            ),
            items: [
              for (final item in branches)
                DropdownMenuItem(
                  value: item.id,
                  child: Text(item.name, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (value) {
              if (value != null) {
                ref.read(bookingCartProvider.notifier).selectBranch(value);
              }
            },
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  SizedBox(
                    width: 72,
                    height: 72,
                    child: Semantics(
                      label: strings.illustrativeDemoBranchArt,
                      child: CareArtwork(art: CareArt.lab),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          branch.addressLabel,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          branch.servicesLabel,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            strings.collectionMode,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: Text(strings.atCentre),
                selected: cart.collectionMode == CollectionMode.atCentre,
                onSelected: (_) => ref
                    .read(bookingCartProvider.notifier)
                    .selectCollectionMode(CollectionMode.atCentre),
              ),
              ChoiceChip(
                label: Text(strings.homeCollection),
                selected: cart.collectionMode == CollectionMode.home,
                onSelected: (_) => ref
                    .read(bookingCartProvider.notifier)
                    .selectCollectionMode(CollectionMode.home),
              ),
            ],
          ),
          if (cart.collectionMode == CollectionMode.home &&
              !branch.supportsHomeCollection) ...[
            const SizedBox(height: 8),
            Text(
              strings.homeCollectionUnavailableAtBranch,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          if (cart.collectionMode == CollectionMode.home) ...[
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('booking-address'),
              controller: _addressController,
              textCapitalization: TextCapitalization.sentences,
              onChanged: ref.read(bookingCartProvider.notifier).updateAddress,
              decoration: InputDecoration(
                labelText: strings.addressLine,
                prefixIcon: const Icon(Icons.home_outlined),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              key: const ValueKey('booking-pincode'),
              controller: _pincodeController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              onChanged: ref.read(bookingCartProvider.notifier).updatePincode,
              decoration: InputDecoration(
                labelText: strings.pincode,
                prefixIcon: const Icon(Icons.pin_drop_outlined),
                counterText: '',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              strings.serviceabilitySimulated,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 20),
          Text(
            strings.chooseDate,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final date in dates)
                ChoiceChip(
                  label: Text(localizations.formatMediumDate(date)),
                  selected:
                      DateUtils.dateOnly(selectedDate) ==
                      DateUtils.dateOnly(date),
                  onSelected: (_) =>
                      ref.read(bookingCartProvider.notifier).selectDate(date),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            strings.availableSlots,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final time in const ['9:30 AM', '11:00 AM', '2:30 PM'])
                ChoiceChip(
                  label: Text(time),
                  selected: cart.timeLabel == time,
                  onSelected: (_) =>
                      ref.read(bookingCartProvider.notifier).selectTime(time),
                ),
              Chip(
                avatar: const Icon(Icons.block_outlined, size: 16),
                label: Text(strings.slotUnavailable),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(height: 20),
          _PriceBreakdown(
            subtotalRupees: cart.subtotalRupees,
            collectionFeeRupees: cart.collectionFeeRupees,
            totalRupees: cart.totalRupees,
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () => _continueToReview(cart),
            child: Text(strings.continueToReview),
          ),
          const SizedBox(height: 8),
          Text(
            strings.reviewDisclosure,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class BookingReviewPage extends ConsumerWidget {
  const BookingReviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final cart = ref.watch(bookingCartProvider);
    final branches = ref.watch(diagnosticBranchesProvider);
    final branch = branches
        .where((item) => item.id == cart.branchId)
        .firstOrNull;
    final date = cart.appointmentDate;
    if (cart.items.isEmpty || branch == null || date == null) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.bookingReview)),
        body: Center(child: Text(strings.addServiceFirst)),
      );
    }

    final modeLabel = cart.collectionMode == CollectionMode.home
        ? strings.homeCollection
        : strings.atCentre;
    final appointmentDate = MaterialLocalizations.of(context)
        .formatMediumDate(date);

    return Scaffold(
      appBar: AppBar(title: Text(strings.bookingReview)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          const DemoBanner(),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.selectedServices,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  for (final service in cart.items)
                    _ReviewRow(
                      label: service.name,
                      value: formatRupees(service.priceRupees),
                    ),
                  const Divider(height: 24),
                  _ReviewRow(label: strings.branch, value: branch.name),
                  _ReviewRow(
                    label: strings.dateAndTime,
                    value: '$appointmentDate · ${cart.timeLabel}',
                  ),
                  _ReviewRow(label: strings.collectionMode, value: modeLabel),
                  if (cart.collectionMode == CollectionMode.home) ...[
                    _ReviewRow(
                      label: strings.collectionAddress,
                      value: '${cart.address}, ${cart.pincode}',
                    ),
                  ],
                  _ReviewRow(
                    label: strings.demoIdentity,
                    value:
                        ref.read(demoAccessProvider) == DemoAccess.guestPreview
                        ? strings.continueAsGuest
                        : strings.patientSignIn,
                  ),
                  const Divider(height: 24),
                  _PriceBreakdown(
                    subtotalRupees: cart.subtotalRupees,
                    collectionFeeRupees: cart.collectionFeeRupees,
                    totalRupees: cart.totalRupees,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            strings.reviewDisclosure,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => context.pop(),
            child: Text(strings.editBooking),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () {
              final first = cart.items.first;
              final bookingId = ref
                  .read(mockBookingsProvider.notifier)
                  .addBooking(
                    testId: first.id,
                    testName: first.name,
                    branchId: branch.id,
                    branchName: branch.name,
                    dateLabel: appointmentDate,
                    timeLabel: cart.timeLabel,
                    modeLabel: modeLabel,
                    priceRupees: first.priceRupees,
                    isGuestBooking:
                        ref.read(demoAccessProvider) == DemoAccess.guestPreview,
                    services: cart.items,
                    collectionFeeRupees: cart.collectionFeeRupees,
                    appointmentDate: date,
                    address: cart.address.isEmpty ? null : cart.address,
                    pincode: cart.pincode.isEmpty ? null : cart.pincode,
                  );
              ref.read(bookingCartProvider.notifier).clear();
              context.go('/booking-confirmation/$bookingId');
            },
            child: Text(strings.confirmDemoBooking),
          ),
        ],
      ),
    );
  }
}

class BookingConfirmationPage extends ConsumerWidget {
  const BookingConfirmationPage({required this.bookingId, super.key});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final bookings = ref.watch(mockBookingsProvider);
    MockBooking? booking;
    for (final candidate in bookings) {
      if (candidate.id == bookingId) {
        booking = candidate;
        break;
      }
    }

    if (booking == null) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.bookingCart)),
        body: Center(child: Text(strings.demoBookingUnavailable)),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(strings.demoBookingPrepared)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const DemoBanner(),
          const SizedBox(height: 24),
          Icon(
            Icons.event_note_rounded,
            size: 56,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 12),
          Text(
            strings.demoBookingPrepared,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            '${strings.demoBookingReference} ${booking.id.toUpperCase()}',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  for (final item in booking.items)
                    _ReviewRow(
                      label: item.testName,
                      value: formatRupees(item.priceRupees),
                    ),
                  _ReviewRow(label: strings.branch, value: booking.branchName),
                  _ReviewRow(
                    label: strings.dateAndTime,
                    value: '${booking.dateLabel} · ${booking.timeLabel}',
                  ),
                  _ReviewRow(
                    label: strings.collectionMode,
                    value: booking.modeLabel,
                  ),
                  if (booking.address != null)
                    _ReviewRow(
                      label: strings.collectionAddress,
                      value: '${booking.address}, ${booking.pincode}',
                    ),
                  _PriceBreakdown(
                    subtotalRupees:
                        booking.totalRupees - booking.collectionFeeRupees,
                    collectionFeeRupees: booking.collectionFeeRupees,
                    totalRupees: booking.totalRupees,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                strings.notARealAppointment,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => context.go('/home'),
                      child: Text(strings.home),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => context.go('/activity'),
                      icon: const Icon(Icons.calendar_month_outlined),
                      label: Text(strings.activity),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppointmentDetailsPage extends ConsumerWidget {
  const AppointmentDetailsPage({required this.bookingId, super.key});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final bookings = ref.watch(mockBookingsProvider);
    MockBooking? booking;
    for (final candidate in bookings) {
      if (candidate.id == bookingId) {
        booking = candidate;
        break;
      }
    }

    if (booking == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Appointment')),
        body: const Center(
          child: Text('This sample appointment is unavailable.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Appointment details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const DemoBanner(),
          const SizedBox(height: 18),
          Text(
            booking.items.length > 1
                ? strings.serviceCount(booking.items.length)
                : booking.testName,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 18),
          _ReviewRow(label: strings.reference, value: booking.id.toUpperCase()),
          _ReviewRow(label: strings.date, value: booking.dateLabel),
          _ReviewRow(label: strings.time, value: booking.timeLabel),
          _ReviewRow(label: strings.location, value: booking.branchName),
          _ReviewRow(label: strings.collection, value: booking.modeLabel),
          _ReviewRow(
            label: strings.demoTotal,
            value: formatRupees(booking.totalRupees),
          ),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: null,
            child: Text(strings.reschedulingUnavailable),
          ),
          const SizedBox(height: 8),
          Text(
            strings.rescheduleCancelNotice,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _PriceBreakdown extends StatelessWidget {
  const _PriceBreakdown({
    required this.subtotalRupees,
    required this.collectionFeeRupees,
    required this.totalRupees,
  });

  final int subtotalRupees;
  final int collectionFeeRupees;
  final int totalRupees;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _ReviewRow(
              label: strings.subtotal,
              value: formatRupees(subtotalRupees),
            ),
            _ReviewRow(
              label: strings.collectionFee,
              value: formatRupees(collectionFeeRupees),
            ),
            const Divider(height: 20),
            _ReviewRow(
              label: strings.total,
              value: formatRupees(totalRupees),
              isEmphasized: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({
    required this.label,
    required this.value,
    this.isEmphasized = false,
  });

  final String label;
  final String value;
  final bool isEmphasized;

  @override
  Widget build(BuildContext context) {
    final style = isEmphasized
        ? Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700)
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: style)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(value, textAlign: TextAlign.end, style: style),
          ),
        ],
      ),
    );
  }
}
