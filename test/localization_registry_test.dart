import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaidyavihar_app/core/localization/language_registry.dart';

void main() {
  test('language registry contains all 25 initial languages', () {
    expect(LanguageRegistry.languages, hasLength(25));
    expect(
      LanguageRegistry.languages.map((item) => item.id).toSet().length,
      25,
    );
  });

  test('only English and Hindi are production-ready', () {
    final production = LanguageRegistry.languages
        .where(
          (item) => item.status == LanguageImplementationStatus.productionReady,
        )
        .map((item) => item.id)
        .toSet();
    expect(production, {'en', 'hi'});
  });

  test('Urdu, Kashmiri and Sindhi are marked RTL', () {
    expect(LanguageRegistry.forId('ur')?.isRtl, isTrue);
    expect(LanguageRegistry.forId('ks')?.isRtl, isTrue);
    expect(LanguageRegistry.forId('sd')?.isRtl, isTrue);
  });

  test('English and Hindi ARBs contain matching required keys', () {
    final en = jsonDecode(
      File('lib/l10n/app_en.arb').readAsStringSync(),
    ) as Map<String, Object?>;
    final hi = jsonDecode(
      File('lib/l10n/app_hi.arb').readAsStringSync(),
    ) as Map<String, Object?>;
    expect(en['appTitle'], isA<String>());
    expect(hi['appTitle'], isA<String>());
    final required = [
      'appTitle',
      'welcomeHeadline',
      'welcomeBody',
      'patientSignIn',
      'continueAsGuest',
      'accountLanguage',
    ];
    for (final key in required) {
      expect(en[key], isA<String>(), reason: 'Missing English key $key');
      expect(hi[key], isA<String>(), reason: 'Missing Hindi key $key');
    }
  });

  test('planned locales are not treated as production-ready', () {
    for (final id in ['bho', 'mai', 'bn', 'mr', 'ta', 'te', 'ur', 'sat']) {
      final language = LanguageRegistry.forId(id);
      expect(language, isNotNull);
      expect(
        language!.status,
        isNot(LanguageImplementationStatus.productionReady),
      );
    }
  });
}
