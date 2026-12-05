import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../l10n/app_localizations.dart';
import '../../authentication/data/demo_access.dart';
import '../../bookings/data/mock_booking_repository.dart';

class ActivityPage extends ConsumerWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final bookings = ref.watch(mockBookingsProvider);
    final access = ref.watch(demoAccessProvider);
    final visibleBookings = access == DemoAccess.guestPreview
        ? bookings.where((booking) => booking.isGuestBooking).toList()
        : bookings;
    final today = DateUtils.dateOnly(DateTime.now());
    final upcoming = visibleBookings
        .where(
          (booking) =>
              booking.appointmentDate == null ||
              !DateUtils.dateOnly(booking.appointmentDate!).isBefore(today),
        )
        .toList();
    final past = visibleBookings
        .where(
          (booking) =>
              booking.appointmentDate != null &&
              DateUtils.dateOnly(booking.appointmentDate!).isBefore(today),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Activity')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          const DemoBanner(),
          const SizedBox(height: 18),
          Text(
            'Appointments and bookings',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          if (visibleBookings.isNotEmpty)
            Wrap(
              spacing: 8,
              children: [
                Chip(
                  avatar: const Icon(Icons.upcoming_outlined, size: 18),
                  label: Text('${strings.upcoming} · ${upcoming.length}'),
                ),
                Chip(
                  avatar: const Icon(Icons.history_rounded, size: 18),
                  label: Text('${strings.past} · ${past.length}'),
                ),
              ],
            ),
          if (upcoming.isEmpty && past.isEmpty)
            const Card(
              child: ListTile(
                leading: Icon(Icons.event_busy_outlined),
                title: Text('No sample bookings yet'),
                subtitle: Text(
                  'Bookings you make in this demo will appear here.',
                ),
              ),
            ),
          for (final booking in [...upcoming, ...past])
            Card(
              child: ListTile(
                onTap: () => context.push('/appointment/${booking.id}'),
                contentPadding: const EdgeInsets.all(14),
                leading: const CircleAvatar(
                  child: Icon(Icons.event_note_outlined),
                ),
                title: Text(booking.testName),
                subtitle: Text(
                  '${booking.dateLabel} · ${booking.timeLabel}\n'
                  '${booking.branchName}\n'
                  '${strings.serviceCount(booking.items.isEmpty ? 1 : booking.items.length)} · '
                  '${booking.modeLabel} · ${strings.demoOnlyStatus}',
                ),
                isThreeLine: true,
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
            ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.receipt_long_outlined),
              ),
              title: const Text('Sample payment history'),
              subtitle: Text(
                'No charges · ${formatRupees(0)} paid in this prototype',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
