import 'package:cupertino_ui/cupertino_ui.dart' as cupertino_ui;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import '../core/config/app_environment.dart';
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
      builder: (context, child) => AppEnvironment.demoMode
          ? child ?? const SizedBox.shrink()
          : const _LiveModeBlockedScreen(),
    );
  }
}

class _LiveModeBlockedScreen extends StatelessWidget {
  const _LiveModeBlockedScreen();

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline_rounded, size: 40),
              const SizedBox(height: 16),
              Text(
                strings.liveModeDisabledTitle,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(strings.liveModeDisabledBody, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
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
