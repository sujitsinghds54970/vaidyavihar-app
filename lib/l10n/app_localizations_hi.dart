// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'वैद्यविहार';

  @override
  String get welcomeHeadline => 'स्वास्थ्य सेवाएँ, अब और आसान।';

  @override
  String get welcomeBody =>
      'जाँच सेवाएँ बुक करें, अपॉइंटमेंट सँभालें और अपनी देखभाल की जानकारी एक जगह रखें।';

  @override
  String get patientSignIn => 'मरीज़ साइन इन';

  @override
  String get continueAsGuest => 'अतिथि के रूप में जारी रखें';

  @override
  String get exploreSampleApp => 'डेमो ऐप देखें';

  @override
  String get home => 'होम';

  @override
  String get explore => 'खोजें';

  @override
  String get activity => 'बुकिंग';

  @override
  String get records => 'रिपोर्ट';

  @override
  String get profile => 'खाता';

  @override
  String get demoNotice =>
      'डेमो अनुभव · केवल नमूना डेटा। कोई वास्तविक बुकिंग, भुगतान, फ़ोन सत्यापन या मेडिकल रिकॉर्ड एक्सेस नहीं होता।';
}
