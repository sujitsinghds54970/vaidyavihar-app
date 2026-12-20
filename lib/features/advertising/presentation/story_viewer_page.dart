import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/advertising_preferences.dart';
import '../data/advertising_repository.dart';
import '../domain/advertising_models.dart';

class StoryViewerPage extends ConsumerStatefulWidget {
  const StoryViewerPage({required this.story, super.key});

  final AdvertisingStory story;

  @override
  ConsumerState<StoryViewerPage> createState() => _StoryViewerPageState();
}

class _StoryViewerPageState extends ConsumerState<StoryViewerPage>
    with WidgetsBindingObserver {
  late final PageController _pageController;
  Timer? _timer;
  int _index = 0;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    WidgetsBinding.instance.addObserver(this);
    _start();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    setState(() => _paused = state != AppLifecycleState.resumed);
    _paused ? _timer?.cancel() : _start();
  }

  void _start() {
    _timer?.cancel();
    if (_paused) return;
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      if (_index < widget.story.pages.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
        );
      } else {
        Navigator.of(context).maybePop();
      }
    });
  }

  void _record(String name, AdvertisingCampaign campaign) {
    final analytics = ref.read(advertisingAnalyticsQueueProvider);
    final branchId = campaign.branchIds.isEmpty
        ? null
        : int.tryParse(campaign.branchIds.first);
    final eventType = name == 'story_dismiss'
        ? 'dismiss'
        : name == 'story_completion'
        ? 'story_complete'
        : name == 'story_view'
        ? 'impression'
        : name;
    final campaignId = int.tryParse(
      campaign.id.replaceAll('campaign-', '').split('-').first,
    );
    if (branchId != null && campaignId != null) {
      analytics.record({
        'campaign_id': campaignId,
        'event_type': eventType,
        'dedup_key':
            'app-$campaignId-$eventType-${DateTime.now().microsecondsSinceEpoch}',
        'branch_id': branchId,
        'placement': 'OPENING_STORY',
        'language': campaign.languages.isEmpty
            ? 'English'
            : campaign.languages.first,
        'occurred_at': DateTime.now().toUtc().toIso8601String(),
      });
    }
    if (campaignId != null) {
      ref
          .read(advertisingRepositoryProvider)
          .recordEvent(
            AdvertisingEvent(
              name: eventType,
              campaignId: campaignId.toString(),
              attributionToken: null,
              occurredAt: DateTime.now(),
              branchId: branchId,
              placement: 'OPENING_STORY',
              language: campaign.languages.isEmpty
                  ? 'English'
                  : campaign.languages.first,
              dedupKey:
                  'app-$campaignId-$eventType-${DateTime.now().microsecondsSinceEpoch}',
            ),
          );
    }
  }

  void _close() {
    _record('story_dismiss', widget.story.pages[_index]);
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final pages = widget.story.pages;
    if (pages.length < 4) {
      return const Scaffold(
        body: Center(
          child: Text('No compatible promotional story is available.'),
        ),
      );
    }
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: pages.length,
            onPageChanged: (index) {
              setState(() {
                _index = index;
                _paused = false;
              });
              _record('story_view', pages[index]);
              if (index == pages.length - 1) {
                _record('story_completion', pages[index]);
              }
            },
            itemBuilder: (context, index) => _StoryPage(
              campaign: pages[index],
              onPausedChanged: (paused) {
                setState(() => _paused = paused);
                paused ? _timer?.cancel() : _start();
              },
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: Row(
                    children: [
                      for (var index = 0; index < pages.length; index++)
                        Expanded(
                          child: Container(
                            height: 3,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              color: index <= _index
                                  ? Colors.white
                                  : Colors.white38,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const Spacer(),
                Align(
                  alignment: Alignment.topRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: _close,
                        child: const Text(
                          'Close',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          _record('story_skip_all', pages[_index]);
                          Navigator.of(context).maybePop();
                        },
                        child: const Text(
                          'Skip all',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryPage extends StatelessWidget {
  const _StoryPage({required this.campaign, required this.onPausedChanged});

  final AdvertisingCampaign campaign;
  final ValueChanged<bool> onPausedChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: (_) => onPausedChanged(true),
      onLongPressEnd: (_) => onPausedChanged(false),
      child: Stack(
        fit: StackFit.expand,
        children: [
          campaign.media.hasImage
              ? Image.network(
                  campaign.media.imageUrl!,
                  fit: BoxFit.cover,
                  cacheWidth: 1080,
                  errorBuilder: (_, _, _) => Container(color: Colors.black),
                )
              : Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF063D3A), Color(0xFF0A8C83)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black87],
                stops: [0.35, 1],
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (campaign.subtitle != null &&
                        campaign.subtitle!.trim().isNotEmpty)
                      Text(
                        campaign.subtitle!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    const SizedBox(height: 8),
                    Text(
                      campaign.title,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      campaign.description,
                      style: const TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          context.push(
                            '/campaign/${campaign.id}',
                            extra: campaign,
                          );
                        },
                        child: Text(campaign.cta.label),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
