import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/demo_banner.dart';
import '../../authentication/data/demo_access.dart';
import '../../diagnostics/data/mock_diagnostics.dart';

class RecordsPage extends ConsumerWidget {
  const RecordsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reports = ref.watch(sampleReportsProvider);
    final access = ref.watch(demoAccessProvider);
    final canViewRecordPreviews = access == DemoAccess.patientPreview;

    return Scaffold(
      appBar: AppBar(title: const Text('Records')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          const DemoBanner(),
          const SizedBox(height: 18),
          Text(
            'Released reports',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          const Text(
            'The items below are synthetic previews, not medical records.',
          ),
          const SizedBox(height: 12),
          if (!canViewRecordPreviews)
            const Card(
              child: ListTile(
                leading: Icon(Icons.lock_outline),
                title: Text('Sign in to view report history'),
                subtitle: Text(
                  'Guest bookings do not include historical records.',
                ),
              ),
            )
          else
            for (final report in reports)
              Card(
                child: ListTile(
                  onTap: () => context.push('/report/${report.id}'),
                  leading: const CircleAvatar(
                    child: Icon(Icons.description_outlined),
                  ),
                  title: Text(report.title),
                  subtitle: Text('${report.dateLabel}\n${report.statusLabel}'),
                  isThreeLine: true,
                  trailing: const Icon(Icons.chevron_right_rounded),
                ),
              ),
          const SizedBox(height: 12),
          const Text(
            'In the live service, access must be checked by the backend and '
            'limited to released reports.',
          ),
        ],
      ),
    );
  }
}

class ReportDetailsPage extends ConsumerWidget {
  const ReportDetailsPage({required this.reportId, super.key});

  final String reportId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reports = ref.watch(sampleReportsProvider);
    if (ref.watch(demoAccessProvider) != DemoAccess.patientPreview) {
      return Scaffold(
        appBar: AppBar(title: const Text('Report preview')),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Report history is not available in guest or signed-out mode.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final matches = reports.where((report) => report.id == reportId);
    final report = matches.isEmpty ? null : matches.first;

    if (report == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Report')),
        body: const Center(child: Text('This sample report is unavailable.')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Report preview')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const DemoBanner(),
          const SizedBox(height: 18),
          Text(
            report.title,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text('${report.dateLabel} · ${report.statusLabel}'),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.description_outlined, size: 32),
                  const SizedBox(height: 14),
                  Text(
                    report.summaryLabel,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'No test values, diagnosis, PDF, or medical advice are '
                    'included in this prototype.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Downloads are not available in this demo.'),
              ),
            ),
            icon: const Icon(Icons.download_outlined),
            label: const Text('Download unavailable in demo'),
          ),
        ],
      ),
    );
  }
}
