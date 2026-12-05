import '../../../core/network/json_contract.dart';

class PatientProfile {
  const PatientProfile({
    required this.patientId,
    required this.displayName,
    required this.mobileNumber,
  });

  final String patientId;
  final String displayName;
  final String mobileNumber;

  factory PatientProfile.fromJson(Map<String, Object?> json) {
    return PatientProfile(
      patientId: requireJsonString(json, 'patientId'),
      displayName: requireJsonString(json, 'displayName'),
      mobileNumber: requireJsonString(json, 'mobileNumber'),
    );
  }
}
