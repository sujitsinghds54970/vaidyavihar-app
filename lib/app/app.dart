import 'package:cupertino_ui/cupertino_ui.dart' as cupertino_ui;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import '../core/localization/locale_provider.dart';
import '../core/theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import 'app_router.dart';

class VaidyaViharApp extends ConsumerWidget {
  const VaidyaViharApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      locale: ref.watch(localeProvider),
      localizationsDelegates: [
        AppLocalizations.delegate,
        const _EnglishMaterialLocalizationsForHindiDelegate(),
        const _EnglishCupertinoLocalizationsForHindiDelegate(),
        GlobalMaterialLocalizations.delegate,
        cupertino_ui.GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}

class _EnglishMaterialLocalizationsForHindiDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _EnglishMaterialLocalizationsForHindiDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'hi';

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      GlobalMaterialLocalizations.delegate.load(const Locale('en'));

  @override
  bool shouldReload(
    covariant _EnglishMaterialLocalizationsForHindiDelegate old,
  ) => false;
}

class _EnglishCupertinoLocalizationsForHindiDelegate
    extends LocalizationsDelegate<cupertino_ui.CupertinoLocalizations> {
  const _EnglishCupertinoLocalizationsForHindiDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'hi';

  @override
  Future<cupertino_ui.CupertinoLocalizations> load(Locale locale) =>
      cupertino_ui.GlobalCupertinoLocalizations.delegate.load(
        const Locale('en'),
      );

  @override
  bool shouldReload(
    covariant _EnglishCupertinoLocalizationsForHindiDelegate old,
  ) => false;
}
