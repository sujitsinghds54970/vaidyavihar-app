import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import 'account_access_gate.dart';
import '../../advertising/data/advertising_preferences.dart';

class PrivacyCenterPage extends ConsumerWidget {
  const PrivacyCenterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final advertising = ref.watch(advertisingPreferencesProvider);
    return AccountAccessGate(
      title: strings.accountPrivacyTitle,
      child: Scaffold(
        appBar: AppBar(title: Text(strings.accountPrivacyTitle)),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          children: [
            Card(
              color: AppColors.accent,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(strings.accountPrivacyOverview),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 18, bottom: 8),
              child: Text(
                strings.accountPrivacyControls,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.manage_accounts_outlined),
                    title: Text(strings.accountDataAccess),
                    subtitle: Text(strings.accountBranchNotSet),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.family_restroom_outlined),
                    title: Text(strings.accountFamilyConsent),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => context.push('/profile/family'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.location_off_outlined),
                    title: Text(strings.accountLocationPrivacy),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const Icon(Icons.auto_stories_outlined),
                    title: const Text('Promotional stories'),
                    subtitle: const Text(
                      'Allow optional health and campaign stories.',
                    ),
                    value: advertising.storiesEnabled,
                    onChanged: (value) => ref
                        .read(advertisingPreferencesProvider.notifier)
                        .setStoriesEnabled(value),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const Icon(Icons.campaign_outlined),
                    title: const Text('Personalized marketing'),
                    subtitle: const Text(
                      'Optional marketing targeting. No health inference.',
                    ),
                    value: advertising.personalizedMarketingEnabled,
                    onChanged: (value) => ref
                        .read(advertisingPreferencesProvider.notifier)
                        .setPersonalizedMarketingEnabled(value),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.notifications_off_outlined),
                    title: Text(strings.accountLockScreenPrivacy),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => context.push('/profile/notifications'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.edit_note_rounded),
                    title: Text(strings.accountCorrectionUnavailable),
                    enabled: false,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.delete_outline_rounded),
                    title: Text(strings.accountDeleteRequestUnavailable),
                    enabled: false,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.policy_outlined),
                    title: Text(strings.accountLegalDocumentsUnavailable),
                    enabled: false,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              strings.accountLegalDisclaimer,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
