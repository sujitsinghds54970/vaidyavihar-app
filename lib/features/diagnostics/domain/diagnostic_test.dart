class DiagnosticTest {
  const DiagnosticTest({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.preparation,
    required this.priceRupees,
    required this.turnaround,
    this.isPackage = false,
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final String preparation;
  final int priceRupees;
  final String turnaround;
  final bool isPackage;
}

class DiagnosticBranch {
  const DiagnosticBranch({
    required this.id,
    required this.name,
    required this.addressLabel,
    required this.servicesLabel,
    this.supportsHomeCollection = false,
  });

  final String id;
  final String name;
  final String addressLabel;
  final String servicesLabel;
  final bool supportsHomeCollection;
}

class SampleReport {
  const SampleReport({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.statusLabel,
    required this.summaryLabel,
  });

  final String id;
  final String title;
  final String dateLabel;
  final String statusLabel;
  final String summaryLabel;
}
