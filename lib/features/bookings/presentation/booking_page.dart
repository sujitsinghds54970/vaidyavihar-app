import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../authentication/data/demo_access.dart';
import '../../bookings/data/mock_booking_repository.dart';
import '../../bookings/domain/mock_booking.dart';
import '../../diagnostics/data/mock_diagnostics.dart';
import '../../diagnostics/domain/diagnostic_test.dart';

class BookingPage extends ConsumerStatefulWidget {
  const BookingPage({required this.testId, super.key});

  final String testId;

  @override
  ConsumerState<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends ConsumerState<BookingPage> {
  String? _branchId;
  String _date = 'Tomorrow';
  String _time = '9:30 AM';
  String _mode = 'At centre';

  @override
  Widget build(BuildContext context) {
    final tests = ref.watch(diagnosticTestsProvider);
    final branches = ref.watch(diagnosticBranchesProvider);
    DiagnosticTest? test;
    for (final candidate in tests) {
      if (candidate.id == widget.testId) {
        test = candidate;
        break;
      }
    }

    if (test == null || branches.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Book a service')),
        body: const Center(child: Text('This sample service is unavailable.')),
      );
    }

    final selectedBranchId = _branchId ?? branches.first.id;
    final selectedBranch = branches.firstWhere(
      (branch) => branch.id == selectedBranchId,
      orElse: () => branches.first,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Choose date and time')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          const DemoBanner(),
          const SizedBox(height: 18),
          Text(
            test.name,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text('${formatRupees(test.priceRupees)} · ${test.turnaround}'),
          const SizedBox(height: 20),
          Text('Sample branch', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: selectedBranch.id,
            isExpanded: true,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.location_on_outlined),
            ),
            items: [
              for (final branch in branches)
                DropdownMenuItem(
                  value: branch.id,
                  child: Text(
                    branch.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (value) => setState(() => _branchId = value),
          ),
          const SizedBox(height: 20),
          Text(
            'Collection option',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (final mode in ['At centre', 'Home collection'])
                ChoiceChip(
                  label: Text(mode),
                  selected: _mode == mode,
                  onSelected: (_) => setState(() => _mode = mode),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Choose a day', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (final date in ['Tomorrow', 'Mon, 7 Dec', 'Tue, 8 Dec'])
                ChoiceChip(
                  label: Text(date),
                  selected: _date == date,
                  onSelected: (_) => setState(() => _date = date),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Available sample times',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final time in ['9:30 AM', '11:00 AM', '2:30 PM'])
                ChoiceChip(
                  label: Text(time),
                  selected: _time == time,
                  onSelected: (_) => setState(() => _time = time),
                ),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {
              final bookingId = ref
                  .read(mockBookingsProvider.notifier)
                  .addBooking(
                    testId: test!.id,
                    testName: test.name,
                    branchId: selectedBranch.id,
                    branchName: selectedBranch.name,
                    dateLabel: _date,
                    timeLabel: _time,
                    modeLabel: _mode,
                    priceRupees: test.priceRupees,
                    isGuestBooking:
                        ref.read(demoAccessProvider) == DemoAccess.guestPreview,
                  );
              context.push('/booking-confirmation/$bookingId');
            },
            child: Text('Review booking · ${formatRupees(test.priceRupees)}'),
          ),
          const SizedBox(height: 8),
          Text(
            'Availability, pricing, and slots are sample values and are not '
            'reserved.',
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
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
        appBar: AppBar(title: const Text('Booking')),
        body: const Center(child: Text('This demo booking is unavailable.')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Booking review')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const DemoBanner(),
          const SizedBox(height: 20),
          const Icon(
            Icons.check_circle_outline_rounded,
            size: 54,
            color: Colors.green,
          ),
          const SizedBox(height: 12),
          Text(
            'Your sample booking is ready',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Reference ${booking.id.toUpperCase()} · demo only',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  _BookingReviewRow(label: 'Service', value: booking.testName),
                  _BookingReviewRow(label: 'Branch', value: booking.branchName),
                  _BookingReviewRow(
                    label: 'Date and time',
                    value: '${booking.dateLabel} · ${booking.timeLabel}',
                  ),
                  _BookingReviewRow(
                    label: 'Collection',
                    value: booking.modeLabel,
                  ),
                  _BookingReviewRow(
                    label: 'Sample amount',
                    value: formatRupees(booking.priceRupees),
                  ),
                  _BookingReviewRow(
                    label: 'Payment',
                    value: booking.paymentComplete
                        ? 'Paid · sample'
                        : 'Not paid · sample',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          if (!booking.paymentComplete)
            FilledButton(
              onPressed: () {
                ref
                    .read(mockBookingsProvider.notifier)
                    .markPaymentComplete(booking!.id);
              },
              child: Text(
                'Simulate payment · ${formatRupees(booking.priceRupees)}',
              ),
            )
          else
            OutlinedButton.icon(
              onPressed: () => context.go('/activity'),
              icon: const Icon(Icons.calendar_month_outlined),
              label: const Text('View activity'),
            ),
          const SizedBox(height: 8),
          Text(
            'No payment was initiated, charged, or sent to a payment provider.',
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class AppointmentDetailsPage extends ConsumerWidget {
  const AppointmentDetailsPage({required this.bookingId, super.key});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
            booking.testName,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 18),
          _BookingReviewRow(
            label: 'Reference',
            value: booking.id.toUpperCase(),
          ),
          _BookingReviewRow(label: 'Date', value: booking.dateLabel),
          _BookingReviewRow(label: 'Time', value: booking.timeLabel),
          _BookingReviewRow(label: 'Location', value: booking.branchName),
          _BookingReviewRow(label: 'Collection', value: booking.modeLabel),
          _BookingReviewRow(
            label: 'Payment',
            value: booking.paymentComplete
                ? 'Paid · sample'
                : 'Not paid · sample',
          ),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Rescheduling is not connected in this demo.'),
              ),
            ),
            child: const Text('Reschedule · demo'),
          ),
          TextButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('No appointment was cancelled. This is a demo.'),
              ),
            ),
            child: const Text('Cancellation information'),
          ),
        ],
      ),
    );
  }
}

class _BookingReviewRow extends StatelessWidget {
  const _BookingReviewRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
