import 'package:flutter/widgets.dart';

enum LanguageImplementationStatus {
  productionReady,
  inProgress,
  planned,
  unavailable,
}

enum LanguagePhase { phase1, phase2, phase3 }

class AppLanguage {
  const AppLanguage({
    required this.id,
    required this.locale,
    required this.nativeName,
    required this.englishName,
    required this.phase,
    required this.status,
    this.isRtl = false,
  });

  final String id;
  final Locale locale;
  final String nativeName;
  final String englishName;
  final LanguagePhase phase;
  final LanguageImplementationStatus status;
  final bool isRtl;

  String get label =>
      nativeName == englishName ? nativeName : '$nativeName · $englishName';
}

class LanguageRegistry {
  static const languages = <AppLanguage>[
    AppLanguage(
      id: 'en',
      locale: Locale('en'),
      nativeName: 'English',
      englishName: 'English',
      phase: LanguagePhase.phase1,
      status: LanguageImplementationStatus.productionReady,
    ),
    AppLanguage(
      id: 'hi',
      locale: Locale('hi'),
      nativeName: 'हिन्दी',
      englishName: 'Hindi',
      phase: LanguagePhase.phase1,
      status: LanguageImplementationStatus.productionReady,
    ),
    AppLanguage(
      id: 'hinglish',
      locale: Locale('en'),
      nativeName: 'Hinglish',
      englishName: 'Hinglish',
      phase: LanguagePhase.phase1,
      status: LanguageImplementationStatus.inProgress,
    ),
    AppLanguage(
      id: 'bho',
      locale: Locale('bho'),
      nativeName: 'भोजपुरी',
      englishName: 'Bhojpuri',
      phase: LanguagePhase.phase1,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'mai',
      locale: Locale('mai'),
      nativeName: 'मैथिली',
      englishName: 'Maithili',
      phase: LanguagePhase.phase1,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'bn',
      locale: Locale('bn'),
      nativeName: 'বাংলা',
      englishName: 'Bengali',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'mr',
      locale: Locale('mr'),
      nativeName: 'मराठी',
      englishName: 'Marathi',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'ta',
      locale: Locale('ta'),
      nativeName: 'தமிழ்',
      englishName: 'Tamil',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'te',
      locale: Locale('te'),
      nativeName: 'తెలుగు',
      englishName: 'Telugu',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'gu',
      locale: Locale('gu'),
      nativeName: 'ગુજરાતી',
      englishName: 'Gujarati',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'kn',
      locale: Locale('kn'),
      nativeName: 'ಕನ್ನಡ',
      englishName: 'Kannada',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'ml',
      locale: Locale('ml'),
      nativeName: 'മലയാളം',
      englishName: 'Malayalam',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'or',
      locale: Locale('or'),
      nativeName: 'ଓଡ଼ିଆ',
      englishName: 'Odia',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'pa',
      locale: Locale('pa'),
      nativeName: 'ਪੰਜਾਬੀ',
      englishName: 'Punjabi',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'ur',
      locale: Locale('ur'),
      nativeName: 'اردو',
      englishName: 'Urdu',
      phase: LanguagePhase.phase2,
      status: LanguageImplementationStatus.planned,
      isRtl: true,
    ),
    AppLanguage(
      id: 'as',
      locale: Locale('as'),
      nativeName: 'অসমীয়া',
      englishName: 'Assamese',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'brx',
      locale: Locale('brx'),
      nativeName: 'बड़ो',
      englishName: 'Bodo',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'doi',
      locale: Locale('doi'),
      nativeName: 'डोगरी',
      englishName: 'Dogri',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'ks',
      locale: Locale('ks'),
      nativeName: 'کٲشُر',
      englishName: 'Kashmiri',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
      isRtl: true,
    ),
    AppLanguage(
      id: 'kok',
      locale: Locale('kok'),
      nativeName: 'कोंकणी',
      englishName: 'Konkani',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'mni',
      locale: Locale('mni'),
      nativeName: 'মৈতৈলোন্',
      englishName: 'Manipuri',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'ne',
      locale: Locale('ne'),
      nativeName: 'नेपाली',
      englishName: 'Nepali',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'sa',
      locale: Locale('sa'),
      nativeName: 'संस्कृतम्',
      englishName: 'Sanskrit',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'sat',
      locale: Locale('sat'),
      nativeName: 'ᱥᱟᱱᱛᱟᱲᱤ',
      englishName: 'Santali',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
    ),
    AppLanguage(
      id: 'sd',
      locale: Locale('sd'),
      nativeName: 'سنڌي',
      englishName: 'Sindhi',
      phase: LanguagePhase.phase3,
      status: LanguageImplementationStatus.planned,
      isRtl: true,
    ),
  ];

  static AppLanguage? forId(String id) {
    for (final language in languages) {
      if (language.id == id) return language;
    }
    return null;
  }

  static AppLanguage? forLocale(Locale locale) {
    for (final language in languages) {
      if (language.locale.languageCode == locale.languageCode &&
          language.status == LanguageImplementationStatus.productionReady) {
        return language;
      }
    }
    return null;
  }
}
