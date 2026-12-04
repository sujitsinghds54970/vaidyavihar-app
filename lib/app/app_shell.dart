import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: strings.home,
          ),
          NavigationDestination(
            icon: const Icon(Icons.search_rounded),
            label: strings.explore,
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            label: strings.activity,
          ),
          NavigationDestination(
            icon: const Icon(Icons.folder_open_outlined),
            label: strings.records,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            label: strings.profile,
          ),
        ],
      ),
    );
  }
}
