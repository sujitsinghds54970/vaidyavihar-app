import '../../../core/network/json_contract.dart';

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

  factory DiagnosticTest.fromJson(Map<String, Object?> json) {
    return DiagnosticTest(
      id: requireJsonString(json, 'id'),
      name: requireJsonString(json, 'name'),
      category: requireJsonString(json, 'category'),
      description: requireJsonString(json, 'description'),
      preparation: requireJsonString(json, 'preparation'),
      priceRupees: requireJsonInt(json, 'priceRupees'),
      turnaround: requireJsonString(json, 'turnaround'),
      isPackage: optionalJsonBool(json, 'isPackage'),
    );
  }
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

  factory DiagnosticBranch.fromJson(Map<String, Object?> json) {
    return DiagnosticBranch(
      id: requireJsonString(json, 'id'),
      name: requireJsonString(json, 'name'),
      addressLabel: requireJsonString(json, 'addressLabel'),
      servicesLabel: requireJsonString(json, 'servicesLabel'),
      supportsHomeCollection: optionalJsonBool(json, 'supportsHomeCollection'),
    );
  }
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
