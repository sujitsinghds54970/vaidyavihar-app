import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'language_registry.dart';

final localeProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale> {
  static const _languageKey = 'selected_language_id';
  static const _onboardingKey = 'language_selection_completed';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  Locale build() {
    _load();
    return const Locale('en');
  }

  Future<void> _load() async {
    final id = await _storage.read(key: _languageKey);
    if (id == null) return;
    final language = LanguageRegistry.forId(id);
    if (language != null &&
        language.status == LanguageImplementationStatus.productionReady) {
      state = language.locale;
    }
  }

  void setLanguage(String languageCode) {
    final language = LanguageRegistry.forId(languageCode);
    if (language == null ||
        language.status != LanguageImplementationStatus.productionReady) {
      return;
    }
    state = language.locale;
    _storage.write(key: _languageKey, value: language.id);
  }

  Future<bool> isFirstLaunchComplete() async =>
      await _storage.read(key: _onboardingKey) == 'true';

  Future<void> completeFirstLaunch() async {
    await _storage.write(key: _onboardingKey, value: 'true');
  }
}
