import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/diagnostic_test.dart';

final diagnosticTestsProvider = Provider<List<DiagnosticTest>>(
  (ref) => const [
    DiagnosticTest(
      id: 'cbc',
      name: 'Complete Blood Count',
      category: 'Blood test',
      description: 'A sample catalogue item for the diagnostic booking demo.',
      preparation: 'Preparation guidance is sample content only.',
      priceRupees: 450,
      turnaround: 'Sample estimate: 1 day',
    ),
    DiagnosticTest(
      id: 'thyroid',
      name: 'Thyroid Profile',
      category: 'Blood test',
      description: 'A sample catalogue item for the diagnostic booking demo.',
      preparation: 'Preparation guidance is sample content only.',
      priceRupees: 750,
      turnaround: 'Sample estimate: 1 day',
    ),
    DiagnosticTest(
      id: 'vitamin-d',
      name: 'Vitamin D',
      category: 'Blood test',
      description: 'A sample catalogue item for the diagnostic booking demo.',
      preparation: 'Preparation guidance is sample content only.',
      priceRupees: 900,
      turnaround: 'Sample estimate: 2 days',
    ),
    DiagnosticTest(
      id: 'lipid',
      name: 'Lipid Profile',
      category: 'Blood test',
      description: 'A sample catalogue item for the diagnostic booking demo.',
      preparation: 'Preparation guidance is sample content only.',
      priceRupees: 650,
      turnaround: 'Sample estimate: 1 day',
    ),
    DiagnosticTest(
      id: 'wellness',
      name: 'Everyday Wellness Panel',
      category: 'Health package',
      description: 'A sample package for exploring the booking flow.',
      preparation: 'Preparation guidance is sample content only.',
      priceRupees: 1499,
      turnaround: 'Sample estimate: 2 days',
      isPackage: true,
    ),
  ],
);

final diagnosticBranchesProvider = Provider<List<DiagnosticBranch>>(
  (ref) => const [
    DiagnosticBranch(
      id: 'central',
      name: 'Central Diagnostic Centre',
      addressLabel: 'Demo location · address not real',
      servicesLabel: 'Sample branch · walk-in appointments',
    ),
    DiagnosticBranch(
      id: 'north',
      name: 'North Collection Centre',
      addressLabel: 'Demo location · address not real',
      servicesLabel: 'Sample branch · collection appointments',
      supportsHomeCollection: true,
    ),
    DiagnosticBranch(
      id: 'south',
      name: 'South Diagnostic Centre',
      addressLabel: 'Demo location · address not real',
      servicesLabel: 'Sample branch · walk-in appointments',
    ),
  ],
);

final sampleReportsProvider = Provider<List<SampleReport>>(
  (ref) => const [
    SampleReport(
      id: 'sample-cbc',
      title: 'Complete Blood Count',
      dateLabel: 'Sample date · 12 Nov 2026',
      statusLabel: 'Released · demo',
      summaryLabel: 'Sample report preview; not a medical result.',
    ),
    SampleReport(
      id: 'sample-thyroid',
      title: 'Thyroid Profile',
      dateLabel: 'Sample date · 28 Oct 2026',
      statusLabel: 'Released · demo',
      summaryLabel: 'Sample report preview; not a medical result.',
    ),
  ],
);
