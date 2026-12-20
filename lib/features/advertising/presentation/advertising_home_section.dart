import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/section_heading.dart';
import '../data/advertising_preferences.dart';
import '../data/advertising_repository.dart';
import '../domain/advertising_models.dart';

String branchIdFromCampaign(
  AdvertisingCampaign campaign,
  String? selectedBranchId,
) {
  if (selectedBranchId != null && selectedBranchId.isNotEmpty) {
    return selectedBranchId;
  }
  if (campaign.branchIds.isNotEmpty) return campaign.branchIds.first;
  return '';
}

class AdvertisingHomeSection extends ConsumerWidget {
  const AdvertisingHomeSection({
    required this.manifest,
    required this.branchId,
    super.key,
  });

  final AdvertisingManifest manifest;
  final String? branchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (manifest.killSwitch) return const SizedBox.shrink();
    final now = DateTime.now();
    final campaigns =
        manifest.campaigns
            .where(
              (campaign) => campaign.isEligible(now: now, branchId: branchId),
            )
            .toList()
          ..sort((a, b) => b.priority.compareTo(a.priority));
    final stories = manifest.stories.where((story) {
      return story.pages.length >= 4 &&
          story.pages.every(
            (page) => page.isEligible(now: now, branchId: branchId),
          );
    }).toList();
    if (campaigns.isEmpty && stories.isEmpty) {
      return const SizedBox.shrink();
    }

    final preferences = ref.watch(advertisingPreferencesProvider);
    void recordImpression(AdvertisingCampaign campaign) {
      final campaignId = int.tryParse(campaign.id);
      final resolvedBranchId = int.tryParse(
        branchIdFromCampaign(campaign, branchId),
      );
      if (campaignId == null || resolvedBranchId == null) return;
      final placement = campaign.placements.isNotEmpty
          ? campaign.placements.first
          : campaign.placement == AdvertisingPlacement.story
          ? 'OPENING_STORY'
          : campaign.placement == AdvertisingPlacement.technology
          ? 'TECHNOLOGY_SHOWCASE'
          : campaign.placement == AdvertisingPlacement.department
          ? 'DEPARTMENT_CARD'
          : campaign.placement == AdvertisingPlacement.campaign
          ? 'CAMPAIGN_CARD'
          : 'HOME_BANNER';
      final now = DateTime.now();
      final dedupKey =
          'app-$campaignId-$placement-$resolvedBranchId-${now.microsecondsSinceEpoch ~/ 300000000}';
      ref.read(advertisingAnalyticsQueueProvider).record({
        'campaign_id': campaignId,
        'event_type': 'impression',
        'dedup_key': dedupKey,
        'branch_id': branchId,
        'placement': placement,
        'language': campaign.languages.isEmpty
            ? 'English'
            : campaign.languages.first,
        'story_item_id': null,
        'occurred_at': now.toUtc().toIso8601String(),
      });
      ref
          .read(advertisingRepositoryProvider)
          .recordEvent(
            AdvertisingEvent(
              name: 'impression',
              campaignId: campaignId.toString(),
              attributionToken: campaign.attributionToken,
              occurredAt: now,
              branchId: resolvedBranchId,
              placement: placement,
              language: campaign.languages.isEmpty
                  ? 'English'
                  : campaign.languages.first,
              dedupKey: dedupKey,
            ),
          );
    }

    final hero = campaigns
        .where((campaign) => campaign.placement == AdvertisingPlacement.hero)
        .take(3)
        .toList();
    final cards = campaigns
        .where((campaign) => campaign.placement != AdvertisingPlacement.hero)
        .take(6)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hero.isNotEmpty) ...[
          SizedBox(
            height: 210,
            child: PageView.builder(
              itemCount: hero.length,
              padEnds: false,
              itemBuilder: (context, index) {
                return VisibilityDetector(
                  key: Key('advertising-hero-${hero[index].id}'),
                  onVisibilityChanged: (info) {
                    if (info.visibleFraction >= 0.6) {
                      recordImpression(hero[index]);
                    }
                  },
                  child: _HeroCampaignCard(campaign: hero[index]),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
        if (cards.isNotEmpty) ...[
          const SectionHeading(title: 'Featured care'),
          const SizedBox(height: 10),
          SizedBox(
            height: 260,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: cards.length,
              padding: EdgeInsets.zero,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return VisibilityDetector(
                  key: Key('advertising-card-${cards[index].id}'),
                  onVisibilityChanged: (info) {
                    if (info.visibleFraction >= 0.6) {
                      recordImpression(cards[index]);
                    }
                  },
                  child: SizedBox(
                    width: 280,
                    child: _CampaignCard(campaign: cards[index]),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
        if (preferences.storiesEnabled && stories.isNotEmpty)
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.primary,
                child: Icon(Icons.auto_stories_outlined),
              ),
              title: const Text('Health stories'),
              subtitle: const Text('Explore the latest approved patient guide'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(
                '/campaign-stories/${stories.first.id}',
                extra: stories.first,
              ),
            ),
          ),
        if (preferences.storiesEnabled && stories.isNotEmpty)
          const SizedBox(height: 20),
      ],
    );
  }
}

class _HeroCampaignCard extends StatelessWidget {
  const _HeroCampaignCard({required this.campaign});

  final AdvertisingCampaign campaign;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    child: InkWell(
      onTap: () => context.push('/campaign/${campaign.id}', extra: campaign),
      child: Stack(
        fit: StackFit.expand,
        children: [
          campaign.media.hasImage
              ? Image.network(
                  campaign.media.imageUrl!,
                  fit: BoxFit.cover,
                  cacheWidth: 1200,
                  errorBuilder: (_, _, _) => Container(color: AppColors.accent),
                )
              : Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.navy, AppColors.primary],
                    ),
                  ),
                ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black87, Colors.transparent],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (campaign.subtitle != null)
                    Text(
                      campaign.subtitle!,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  Text(
                    campaign.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _CampaignCard extends StatelessWidget {
  const _CampaignCard({required this.campaign});

  final AdvertisingCampaign campaign;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => context.push('/campaign/${campaign.id}', extra: campaign),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: campaign.media.hasImage
                ? Image.network(
                    campaign.media.imageUrl!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    cacheWidth: 720,
                    errorBuilder: (_, _, _) =>
                        Container(color: AppColors.accent),
                  )
                : Container(
                    width: double.infinity,
                    color: AppColors.accent,
                    child: const Icon(
                      Icons.medical_services_outlined,
                      size: 48,
                      color: AppColors.primary,
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  campaign.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  campaign.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
