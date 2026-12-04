import 'package:flutter_riverpod/flutter_riverpod.dart';

enum DemoAccess { anonymous, patientPreview, guestPreview }

final demoAccessProvider = NotifierProvider<DemoAccessController, DemoAccess>(
  DemoAccessController.new,
);

class DemoAccessController extends Notifier<DemoAccess> {
  @override
  DemoAccess build() => DemoAccess.anonymous;

  void enterPatientPreview() {
    state = DemoAccess.patientPreview;
  }

  void enterGuestPreview() {
    state = DemoAccess.guestPreview;
  }

  void signOut() {
    state = DemoAccess.anonymous;
  }
}
