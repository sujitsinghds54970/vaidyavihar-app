import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../core/localization/language_registry.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_providers.dart';
import '../domain/account_models.dart';
import 'account_access_gate.dart';
import 'account_widgets.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final profile = ref.watch(accountProfileProvider);
    return AccountAccessGate(
      title: strings.accountDashboardTitle,
      child: Scaffold(
        appBar: AppBar(
          title: Text(strings.accountDashboardTitle),
          actions: [
            IconButton(
              tooltip: strings.accountSettings,
              onPressed: () => context.push('/profile/security'),
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        body: profile.when(
          loading: () => const _AccountLoading(),
          error: (error, stackTrace) => _AccountUnavailable(
            message: strings.accountUnavailable,
            onRetry: () => ref.invalidate(accountProfileProvider),
          ),
          data: (account) => _AccountDashboard(profile: account),
        ),
      ),
    );
  }
}

class _AccountDashboard extends ConsumerWidget {
  const _AccountDashboard({required this.profile});

  final PatientAccountProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final locale = ref.watch(localeProvider);
    final basics = [
      profile.displayName.trim().isNotEmpty,
      (profile.email?.trim().isNotEmpty ?? false),
      (profile.mobileNumber?.trim().isNotEmpty ?? false),
    ];
    final completion = basics.where((value) => value).length / basics.length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
      children: [
        if (AppEnvironment.demoMode) ...[
          const DemoBanner(),
          const SizedBox(height: 14),
        ],
        _ProfileHero(profile: profile),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        strings.accountProfileCompletion,
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    Text('${(completion * 100).round()}%'),
                  ],
                ),
                const SizedBox(height: 9),
                LinearProgressIndicator(value: completion),
                const SizedBox(height: 8),
                Text(
                  strings.accountProfileCompletionBody,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        AccountSectionHeading(strings.accountDashboardHeading),
        LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth = (constraints.maxWidth - 12) / 2;
            final cards = [
              AccountFeatureCard(
                title: strings.accountMyHealthRecords,
                icon: Icons.folder_open_rounded,
                route: '/records',
                imageAsset: 'assets/images/reports_hero.jpg',
              ),
              AccountFeatureCard(
                title: strings.accountMyAppointments,
                icon: Icons.calendar_month_rounded,
                route: '/activity',
                onTap: () => context.go('/activity'),
              ),
              AccountFeatureCard(
                title: strings.accountMyFamily,
                icon: Icons.family_restroom_rounded,
                route: '/profile/family',
              ),
              AccountFeatureCard(
                title: strings.accountHomeCollection,
                icon: Icons.home_work_rounded,
                route: '/home-collection',
                imageAsset: 'assets/images/home_collection_hero.jpg',
              ),
              AccountFeatureCard(
                title: strings.accountPaymentsInvoices,
                icon: Icons.receipt_long_rounded,
                route: '/billing',
              ),
              AccountFeatureCard(
                title: strings.accountSavedAddresses,
                icon: Icons.location_on_outlined,
                route: '/home-collection/addresses',
              ),
              AccountFeatureCard(
                title: strings.accountNotificationSettings,
                icon: Icons.notifications_active_outlined,
                route: '/profile/notifications',
              ),
              AccountFeatureCard(
                title: strings.accountHelpSupport,
                icon: Icons.support_agent_rounded,
                route: '/support',
              ),
            ];
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final card in cards)
                  SizedBox(width: itemWidth, child: card),
              ],
            );
          },
        ),
        AccountSectionHeading(strings.accountSettings),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.badge_outlined),
                title: Text(strings.accountEditProfile),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/profile/edit'),
              ),
              const Divider(height: 1, indent: 56),
              ListTile(
                leading: const Icon(Icons.health_and_safety_outlined),
                title: Text(strings.accountHealthProfile),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/profile/health'),
              ),
              const Divider(height: 1, indent: 56),
              ListTile(
                leading: const Icon(Icons.security_outlined),
                title: Text(strings.accountSecurityTitle),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/profile/security'),
              ),
              const Divider(height: 1, indent: 56),
              ListTile(
                leading: const Icon(Icons.privacy_tip_outlined),
                title: Text(strings.accountPrivacyTitle),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/profile/privacy'),
              ),
              const Divider(height: 1, indent: 56),
              ListTile(
                leading: const Icon(Icons.language_outlined),
                title: Text(strings.accountLanguage),
                subtitle: Text(
                  LanguageRegistry.forLocale(locale)?.label ??
                      strings.accountEnglish,
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _chooseLanguage(context, ref, locale.languageCode),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _chooseLanguage(
    BuildContext context,
    WidgetRef ref,
    String currentLanguage,
  ) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: StatefulBuilder(
          builder: (context, setSheetState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Text(
                  'Choose language',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              for (final language in LanguageRegistry.languages)
                ListTile(
                  enabled:
                      language.status ==
                      LanguageImplementationStatus.productionReady,
                  title: Text(language.label),
                  subtitle: Text(
                    language.status ==
                            LanguageImplementationStatus.productionReady
                        ? 'Available'
                        : 'Planned / unavailable',
                  ),
                  trailing: currentLanguage == language.id
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap:
                      language.status ==
                          LanguageImplementationStatus.productionReady
                      ? () {
                          ref
                              .read(localeProvider.notifier)
                              .setLanguage(language.id);
                          setSheetState(() {});
                          Navigator.of(sheetContext).pop();
                        }
                      : null,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileHero extends StatelessWidget {
  const _ProfileHero({required this.profile});

  final PatientAccountProfile profile;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final initials = profile.displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part.substring(0, 1).toUpperCase())
        .join();
    final patientId = profile.patientId;
    final maskedPatientId = patientId == null || patientId.isEmpty
        ? null
        : '•••• ${patientId.substring(patientId.length > 4 ? patientId.length - 4 : 0)}';
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, Color(0xFF124C55)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 31,
                backgroundColor: Colors.white.withValues(alpha: 0.18),
                foregroundColor: Colors.white,
                child: Text(
                  initials.isEmpty ? '•' : initials,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.displayName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      profile.isSynthetic
                          ? strings.accountDemoIdentity
                          : profile.isVerified
                          ? strings.accountVerified
                          : strings.accountVerificationPending,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.88),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: strings.accountEditProfile,
                onPressed: () => context.push('/profile/edit'),
                color: Colors.white,
                icon: const Icon(Icons.edit_outlined),
              ),
            ],
          ),
          if (maskedPatientId != null) ...[
            const SizedBox(height: 16),
            Text(
              '${strings.patientIdLabel}: $maskedPatientId',
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: Colors.white.withValues(alpha: 0.92)),
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: Colors.white70,
                size: 18,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${strings.accountPrimaryBranch}: ${strings.accountBranchNotSet}',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: Colors.white.withValues(alpha: 0.86)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AccountLoading extends StatelessWidget {
  const _AccountLoading();

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const SizedBox(height: 16),
      Container(
        height: 154,
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(26),
        ),
      ),
      const SizedBox(height: 14),
      const LinearProgressIndicator(),
    ],
  );
}

class _AccountUnavailable extends StatelessWidget {
  const _AccountUnavailable({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lock_outline_rounded, size: 42),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          TextButton(
            onPressed: onRetry,
            child: Text(AppLocalizations.of(context).retry),
          ),
        ],
      ),
    ),
  );
}
