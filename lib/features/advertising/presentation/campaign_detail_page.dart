import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../diagnostics/data/diagnostic_repositories.dart';
import '../../diagnostics/domain/diagnostic_test.dart';
import '../../bookings/domain/booking_cart.dart';
import '../data/advertising_repository.dart';
import '../domain/advertising_models.dart';

class CampaignDetailPage extends ConsumerWidget {
  const CampaignDetailPage({required this.campaign, super.key});

  final AdvertisingCampaign campaign;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branches =
        ref.watch(diagnosticBranchesProvider).asData?.value ??
        const <DiagnosticBranch>[];
    final eligibleBranches = campaign.branchIds.isEmpty
        ? branches
        : branches
              .where((branch) => campaign.branchIds.contains(branch.id))
              .toList(growable: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Campaign details')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: campaign.media.hasImage
                  ? Image.network(
                      campaign.media.imageUrl!,
                      fit: BoxFit.cover,
                      cacheWidth: 1200,
                      errorBuilder: (_, _, _) => const _MediaUnavailable(),
                    )
                  : const _MediaUnavailable(),
            ),
          ),
          const SizedBox(height: 18),
          if (campaign.subtitle != null && campaign.subtitle!.trim().isNotEmpty)
            Text(
              campaign.subtitle!,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          const SizedBox(height: 6),
          Text(
            campaign.title,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Text(campaign.description),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Eligible branches',
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  if (eligibleBranches.isEmpty)
                    const Text(
                      'No eligible branch is available from the current catalog.',
                    )
                  else
                    for (final branch in eligibleBranches)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(
                          Icons.location_on_outlined,
                          color: AppColors.primary,
                        ),
                        title: Text(branch.name),
                        subtitle: Text(branch.addressLabel),
                      ),
                ],
              ),
            ),
          ),
          if (campaign.terms != null && campaign.terms!.trim().isNotEmpty) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Terms',
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    Text(campaign.terms!),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
          child: FilledButton(
            onPressed: eligibleBranches.isEmpty
                ? null
                : () => _onCta(context, ref, campaign.cta),
            child: Text(campaign.cta.label),
          ),
        ),
      ),
    );
  }

  Future<void> _onCta(
    BuildContext context,
    WidgetRef ref,
    AdvertisingCta cta,
  ) async {
    switch (cta.type) {
      case AdvertisingCtaType.testDetail:
        final id = cta.destination ?? campaign.serviceId;
        if (id == '/patient-portal/profile') {
          context.go('/profile');
        } else if (id == '/patient-portal/reports') {
          context.go('/records');
        } else if (id != null && id.startsWith('/')) {
          if (campaign.testRefs.isNotEmpty) {
            final testRef = campaign.testRefs.first;
            final attribution = await ref
                .read(advertisingRepositoryProvider)
                .requestAttribution(
                  campaignId: int.tryParse(campaign.id) ?? 0,
                  branchId: testRef.branchId,
                  placement: campaign.placements.isNotEmpty
                      ? campaign.placements.first
                      : 'HOME_BANNER',
                );
            if (!context.mounted) return;
            if (!context.mounted) return;
            if (attribution != null) {
              ref
                  .read(bookingCartProvider.notifier)
                  .setAttributionToken(attribution.token);
            }
            ref
                .read(bookingCartProvider.notifier)
                .selectBranch(testRef.branchId.toString());
            context.push('/booking/${testRef.testId}');
          } else {
            context.go('/explore');
          }
        } else if (id != null) {
          context.push('/test/$id');
        }
      case AdvertisingCtaType.department:
        final department = cta.destination ?? campaign.department;
        context.go(
          '/explore${department == null ? '' : '?category=$department'}',
        );
      case AdvertisingCtaType.packageDetail:
        final id = cta.destination ?? campaign.packageId;
        if (id != null) context.push('/test/$id');
      case AdvertisingCtaType.branch:
        context.push('/branches');
      case AdvertisingCtaType.booking:
        if (cta.destination == 'activity') {
          context.go('/activity');
        } else {
          final branchId = campaign.testRefs.isNotEmpty
              ? campaign.testRefs.first.branchId
              : campaign.branchIds.isNotEmpty
              ? int.tryParse(campaign.branchIds.first)
              : null;
          final testId = campaign.testRefs.isNotEmpty
              ? campaign.testRefs.first.testId
              : int.tryParse(cta.destination ?? '');
          if (branchId != null) {
            final attribution = await ref
                .read(advertisingRepositoryProvider)
                .requestAttribution(
                  campaignId: int.tryParse(campaign.id) ?? 0,
                  branchId: branchId,
                  placement: campaign.placements.isNotEmpty
                      ? campaign.placements.first
                      : 'HOME_BANNER',
                );
            if (attribution != null) {
              ref
                  .read(bookingCartProvider.notifier)
                  .setAttributionToken(attribution.token);
            }
            ref
                .read(bookingCartProvider.notifier)
                .selectBranch(branchId.toString());
          }
          if (!context.mounted) return;
          if (testId != null) {
            context.push('/booking/$testId');
          } else {
            context.go('/explore');
          }
        }
      case AdvertisingCtaType.offer:
        context.push('/engagement');
      case AdvertisingCtaType.call:
        final destination = cta.destination;
        if (destination == null ||
            !RegExp(r'^tel:\+[1-9][0-9]{7,14}$').hasMatch(destination)) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('This contact action is unavailable.'),
            ),
          );
        } else {
          await launchUrl(Uri.parse(destination));
        }
      case AdvertisingCtaType.https:
        final destination = cta.destination;
        final uri = destination == null ? null : Uri.tryParse(destination);
        if (uri == null ||
            uri.scheme != 'https' ||
            (uri.host != 'vaidyavihar.in' &&
                !uri.host.endsWith('.vaidyavihar.in'))) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('This link is unavailable.')),
          );
        } else {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      case AdvertisingCtaType.unsupported:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('This promotion action is unavailable.'),
          ),
        );
    }
  }
}

class _MediaUnavailable extends StatelessWidget {
  const _MediaUnavailable();

  @override
  Widget build(BuildContext context) => Container(
    color: AppColors.accent,
    child: const Center(
      child: Icon(
        Icons.image_not_supported_outlined,
        size: 48,
        color: AppColors.primary,
      ),
    ),
  );
}
