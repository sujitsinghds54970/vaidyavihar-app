// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'VaidyaVihar';

  @override
  String get welcomeHeadline => 'Healthcare, made easier.';

  @override
  String get welcomeBody =>
      'Book diagnostic services, manage appointments, and keep your care information together.';

  @override
  String get patientSignIn => 'Patient sign in';

  @override
  String get continueAsGuest => 'Continue as a guest';

  @override
  String get exploreSampleApp => 'Explore the sample app';

  @override
  String get home => 'Home';

  @override
  String get explore => 'Explore';

  @override
  String get activity => 'Bookings';

  @override
  String get records => 'Reports';

  @override
  String get profile => 'Account';

  @override
  String get demoNotice =>
      'Demo experience · sample data only. No real booking, payment, phone verification, or medical record access occurs.';
}
