import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/locale_provider.dart';
import '../../../core/config/app_environment.dart';
import '../../../core/security/secure_token_store.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../authentication/data/authentication_providers.dart';
import '../../authentication/data/demo_access.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final demoAccess = ref.watch(demoAccessProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          const DemoBanner(),
          const SizedBox(height: 18),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person_outline)),
              title: const Text('Sample patient profile'),
              subtitle: const Text('No personal information is stored.'),
              trailing: const Icon(Icons.lock_outline),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your account',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.language_outlined),
            title: const Text('Language'),
            subtitle: Text(locale.languageCode == 'hi' ? 'हिन्दी' : 'English'),
            onTap: () => showModalBottomSheet<void>(
              context: context,
              builder: (sheetContext) => SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      title: const Text('English'),
                      trailing: locale.languageCode == 'en'
                          ? const Icon(Icons.check_rounded)
                          : null,
                      onTap: () {
                        ref.read(localeProvider.notifier).setLanguage('en');
                        Navigator.of(sheetContext).pop();
                      },
                    ),
                    ListTile(
                      title: const Text('हिन्दी'),
                      trailing: locale.languageCode == 'hi'
                          ? const Icon(Icons.check_rounded)
                          : null,
                      onTap: () {
                        ref.read(localeProvider.notifier).setLanguage('hi');
                        Navigator.of(sheetContext).pop();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.notifications_none_rounded),
            title: const Text('Notifications'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => context.push('/notifications'),
          ),
          ListTile(
            leading: const Icon(Icons.help_outline_rounded),
            title: const Text('Help and support'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => context.push('/support'),
          ),
          const Divider(height: 28),
          const ListTile(
            leading: Icon(Icons.privacy_tip_outlined),
            title: Text('Privacy and consent'),
            subtitle: Text(
              'Consent controls will be connected to reviewed APIs.',
            ),
          ),
          if (demoAccess != DemoAccess.anonymous)
            OutlinedButton.icon(
              onPressed: () async {
                try {
                  if (AppEnvironment.liveApiEnabled) {
                    await ref.read(authenticationSessionProvider).signOut();
                  } else {
                    await ref.read(secureTokenStoreProvider).clear();
                  }
                  ref.read(demoAccessProvider.notifier).signOut();
                  if (context.mounted) context.go('/welcome');
                } catch (_) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Sign-out could not be completed. Local session '
                          'credentials were cleared.',
                        ),
                      ),
                    );
                    ref.read(demoAccessProvider.notifier).signOut();
                    context.go('/welcome');
                  }
                }
              },
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Sign out'),
            )
          else
            TextButton(
              onPressed: () => context.go('/welcome'),
              child: const Text('Back to welcome screen'),
            ),
        ],
      ),
    );
  }
}
