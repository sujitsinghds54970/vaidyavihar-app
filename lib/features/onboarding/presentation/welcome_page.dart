import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/theme/app_colors.dart';
import '../../authentication/data/demo_access.dart';
import '../../../core/config/app_environment.dart';
import '../../../core/localization/locale_provider.dart';
import 'language_selection_page.dart';

final _firstLaunchCompleteProvider = FutureProvider<bool>((ref) async {
  return ref.read(localeProvider.notifier).isFirstLaunchComplete();
});

class WelcomePage extends ConsumerWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final strings = AppLocalizations.of(context);
    final firstLaunch = ref.watch(_firstLaunchCompleteProvider);
    if (firstLaunch.hasValue && firstLaunch.value == false) {
      return const LanguageSelectionPage();
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => context.push('/language-selection'),
                    icon: const Icon(Icons.language_rounded),
                    label: const Text('Language'),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.health_and_safety_outlined,
                      color: AppColors.primary,
                      size: 30,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  strings.welcomeHeadline,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  strings.welcomeBody,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.mutedInk,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),
                const _WelcomeBenefit(
                  icon: Icons.search_rounded,
                  title: 'Find the right service',
                  subtitle: 'Browse tests and sample locations.',
                ),
                const _WelcomeBenefit(
                  icon: Icons.event_available_outlined,
                  title: 'Plan your visit',
                  subtitle: 'Choose a time that works for you.',
                ),
                const _WelcomeBenefit(
                  icon: Icons.folder_open_outlined,
                  title: 'Keep reports together',
                  subtitle: 'See released reports in one place.',
                ),
                const SizedBox(height: 24),
                if (AppEnvironment.demoMode) const DemoBanner(),
                const SizedBox(height: 22),
                FilledButton(
                  onPressed: () => context.go('/patient-login'),
                  child: Text(strings.patientSignIn),
                ),
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () => context.go('/guest'),
                  child: Text(strings.continueAsGuest),
                ),
                if (AppEnvironment.demoMode)
                  TextButton(
                    onPressed: () {
                      ref
                          .read(demoAccessProvider.notifier)
                          .enterPatientPreview();
                      context.go('/home');
                    },
                    child: Text(strings.exploreSampleApp),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeBenefit extends StatelessWidget {
  const _WelcomeBenefit({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.mutedInk),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
