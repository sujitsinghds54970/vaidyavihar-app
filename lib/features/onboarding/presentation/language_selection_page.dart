import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/language_registry.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../core/theme/app_colors.dart';

class LanguageSelectionPage extends ConsumerStatefulWidget {
  const LanguageSelectionPage({this.canSkip = false, super.key});

  final bool canSkip;

  @override
  ConsumerState<LanguageSelectionPage> createState() =>
      _LanguageSelectionPageState();
}

class _LanguageSelectionPageState extends ConsumerState<LanguageSelectionPage> {
  final _query = TextEditingController();
  String _selectedId = 'en';

  @override
  void initState() {
    super.initState();
    final deviceCode = ui.PlatformDispatcher.instance.locale.languageCode;
    if (deviceCode == 'hi') _selectedId = 'hi';
  }

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selected = LanguageRegistry.forId(_selectedId);
    final query = _query.text.trim().toLowerCase();
    final languages = LanguageRegistry.languages.where((language) {
      if (query.isEmpty) return true;
      return language.nativeName.toLowerCase().contains(query) ||
          language.englishName.toLowerCase().contains(query) ||
          language.id.toLowerCase().contains(query);
    }).toList();

    final deviceCode = ui.PlatformDispatcher.instance.locale.languageCode;
    final deviceLanguage = LanguageRegistry.forId(
      deviceCode == 'hi' ? 'hi' : 'en',
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose language'),
        automaticallyImplyLeading: widget.canSkip,
        actions: [
          if (widget.canSkip)
            TextButton(
              onPressed: () async {
                await ref.read(localeProvider.notifier).completeFirstLaunch();
                if (context.mounted) context.pop();
              },
              child: const Text('Skip'),
            ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            Text(
              'VaidyaVihar',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Choose your preferred language',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Essential workflows will use available verified translations. '
              'Unreviewed languages are clearly marked as planned.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _query,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'Search language',
                prefixIcon: Icon(Icons.search_rounded),
                border: OutlineInputBorder(),
              ),
            ),
            if (deviceLanguage != null) ...[
              const SizedBox(height: 16),
              Text(
                'Suggested for this device',
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              _LanguageTile(
                language: deviceLanguage,
                selected: _selectedId == deviceLanguage.id,
                onSelected:
                    deviceLanguage.status ==
                        LanguageImplementationStatus.productionReady
                    ? () => setState(() => _selectedId = deviceLanguage.id)
                    : null,
              ),
            ],
            const SizedBox(height: 16),
            Text(
              'All languages',
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            for (final language in languages)
              _LanguageTile(
                language: language,
                selected: _selectedId == language.id,
                onSelected:
                    language.status ==
                        LanguageImplementationStatus.productionReady
                    ? () => setState(() => _selectedId = language.id)
                    : null,
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed:
                  selected == null ||
                      selected.status !=
                          LanguageImplementationStatus.productionReady
                  ? null
                  : () async {
                      ref
                          .read(localeProvider.notifier)
                          .setLanguage(selected.id);
                      await ref
                          .read(localeProvider.notifier)
                          .completeFirstLaunch();
                      if (context.mounted) context.go('/welcome');
                    },
              child: Text(
                selected?.status == LanguageImplementationStatus.productionReady
                    ? 'Continue in ${selected!.nativeName}'
                    : 'Select a supported language',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.language,
    required this.selected,
    required this.onSelected,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback? onSelected;

  @override
  Widget build(BuildContext context) {
    final status = switch (language.status) {
      LanguageImplementationStatus.productionReady => 'Available',
      LanguageImplementationStatus.inProgress => 'In progress',
      LanguageImplementationStatus.planned => 'Planned',
      LanguageImplementationStatus.unavailable => 'Unavailable',
    };
    return Card(
      child: ListTile(
        enabled: onSelected != null,
        onTap: onSelected,
        leading: CircleAvatar(
          backgroundColor: selected ? AppColors.primary : AppColors.accent,
          foregroundColor: selected ? Colors.white : AppColors.primary,
          child: Text(language.nativeName.characters.take(1).toString()),
        ),
        title: Text(language.nativeName),
        subtitle: Text('${language.englishName} · $status'),
        trailing: selected
            ? const Icon(Icons.check_circle_rounded)
            : onSelected == null
            ? const Icon(Icons.schedule_outlined)
            : const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
