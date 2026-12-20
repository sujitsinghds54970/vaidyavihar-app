import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/config/mobile_app_configuration.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/security/secure_token_store.dart';
import '../domain/advertising_models.dart';

abstract interface class AdvertisingRepository {
  Future<AdvertisingManifest> fetchManifest({
    String? branchId,
    String languageCode = 'en',
  });

  Future<void> recordEvent(AdvertisingEvent event);

  Future<AdvertisingAttribution?> requestAttribution({
    required int campaignId,
    required int branchId,
    required String placement,
  });
}

class AdvertisingEvent {
  const AdvertisingEvent({
    required this.name,
    required this.campaignId,
    required this.attributionToken,
    required this.occurredAt,
    this.branchId,
    this.placement = 'HOME_BANNER',
    this.language = 'English',
    this.storyItemId,
    this.dedupKey,
  });

  final String name;
  final String campaignId;
  final String? attributionToken;
  final DateTime occurredAt;
  final int? branchId;
  final String placement;
  final String language;
  final int? storyItemId;
  final String? dedupKey;

  Map<String, Object?> toJson() => {
    'name': name,
    'campaign_id': campaignId,
    if (attributionToken != null) 'attribution': attributionToken,
    'occurred_at': occurredAt.toUtc().toIso8601String(),
    if (branchId != null) 'branch_id': branchId,
    'placement': placement,
    'language': language,
    if (storyItemId != null) 'story_item_id': storyItemId,
    if (dedupKey != null) 'dedup_key': dedupKey,
  };
}

class ConfigurationAdvertisingRepository implements AdvertisingRepository {
  ConfigurationAdvertisingRepository(this._configuration);

  final MobileAppConfiguration _configuration;

  @override
  Future<AdvertisingManifest> fetchManifest({
    String? branchId,
    String languageCode = 'en',
  }) async {
    final advertising = _configuration.content['advertising'];
    if (advertising is Map) {
      final dedicated = Map<String, Object?>.from(advertising);
      if (dedicated['kill_switch'] == true ||
          dedicated['enabled'] == false ||
          dedicated['published'] == false) {
        return AdvertisingManifest(
          schemaVersion: 1,
          publishRevision: '0',
          campaigns: const [],
          stories: const [],
          killSwitch: true,
        );
      }
      final rawCampaigns = dedicated['campaigns'];
      final campaigns = <AdvertisingCampaign>[];
      if (rawCampaigns is List) {
        for (var index = 0; index < rawCampaigns.length; index++) {
          final raw = rawCampaigns[index];
          if (raw is! Map) continue;
          final map = Map<String, Object?>.from(raw);
          final id = map['id']?.toString();
          final title = map['title'];
          final creativeType = map['creative_type'];
          final imageUrl = map['image_url'];
          final cta = map['cta'];
          if (title is! String || cta is! Map || creativeType is! String) {
            continue;
          }
          final validUntil = map['valid_until'];
          if (validUntil is String &&
              (DateTime.tryParse(validUntil)?.isBefore(DateTime.now()) ??
                  false)) {
            continue;
          }
          if (creativeType != 'image' && creativeType != 'video') continue;
          if (imageUrl is! String ||
              !imageUrl.startsWith('https://vaidyavihar.in/')) {
            continue;
          }
          final branches = map['branch_ids'] is List
              ? (map['branch_ids'] as List)
                    .map((item) => item.toString())
                    .toList(growable: false)
              : const <String>[];
          if (branches.isNotEmpty &&
              (branchId == null || !branches.contains(branchId))) {
            continue;
          }
          final ctaMap = Map<String, Object?>.from(cta);
          final ctaType = ctaMap['type'];
          if (ctaType is! String) continue;
          final acceptedCta = switch (ctaType) {
            'branch' => AdvertisingCtaType.branch,
            'booking' => AdvertisingCtaType.booking,
            'test_detail' => AdvertisingCtaType.testDetail,
            'package_detail' => AdvertisingCtaType.packageDetail,
            'department' => AdvertisingCtaType.department,
            'offer' => AdvertisingCtaType.offer,
            'call' => AdvertisingCtaType.call,
            'https' => AdvertisingCtaType.https,
            _ => AdvertisingCtaType.unsupported,
          };
          if (acceptedCta == AdvertisingCtaType.unsupported) continue;
          campaigns.add(
            AdvertisingCampaign(
              id: id?.isNotEmpty == true ? id! : 'campaign-$index',
              title: title,
              description: map['description'] is String
                  ? map['description'] as String
                  : '',
              placement: AdvertisingPlacement.hero,
              priority: map['priority'] is int ? map['priority'] as int : 0,
              media: AdvertisingMedia(
                creativeType: creativeType == 'video'
                    ? AdvertisingCreativeType.video
                    : AdvertisingCreativeType.image,
                imageUrl: creativeType == 'image' ? imageUrl : null,
                posterUrl: creativeType == 'video' ? imageUrl : null,
              ),
              cta: AdvertisingCta(
                type: acceptedCta,
                destination: ctaMap['destination'] is String
                    ? ctaMap['destination'] as String
                    : null,
              ),
              branchIds: branches,
            ),
          );
        }
      }
      final stories = <AdvertisingStory>[];
      final rawStories = dedicated['stories'];
      if (rawStories is List) {
        for (var index = 0; index < rawStories.length; index++) {
          final raw = rawStories[index];
          if (raw is! Map) continue;
          final map = Map<String, Object?>.from(raw);
          final rawPages = map['pages'];
          if (rawPages is! List || rawPages.length < 4) continue;
          final pages = <AdvertisingCampaign>[];
          for (var pageIndex = 0; pageIndex < rawPages.length; pageIndex++) {
            final rawPage = rawPages[pageIndex];
            if (rawPage is! Map) continue;
            final page = Map<String, Object?>.from(rawPage);
            final title = page['title'];
            if (title is! String) continue;
            pages.add(
              AdvertisingCampaign(
                id: 'story-$index-$pageIndex',
                title: title,
                description: page['description'] is String
                    ? page['description'] as String
                    : '',
                placement: AdvertisingPlacement.story,
                priority: pageIndex,
                media: const AdvertisingMedia(
                  creativeType: AdvertisingCreativeType.image,
                  imageUrl: 'https://vaidyavihar.in/assets/story.webp',
                ),
                cta: const AdvertisingCta(
                  type: AdvertisingCtaType.booking,
                  destination: 'cbc',
                  label: 'Continue',
                ),
                branchIds: page['branch_ids'] is List
                    ? (page['branch_ids'] as List)
                          .map((item) => item.toString())
                          .toList(growable: false)
                    : const [],
              ),
            );
          }
          if (pages.length >= 4) {
            stories.add(
              AdvertisingStory(
                id: map['id'] is String ? map['id'] as String : 'story-$index',
                pages: pages,
              ),
            );
          }
        }
      }
      return AdvertisingManifest(
        schemaVersion: 1,
        publishRevision: dedicated['publish_revision']?.toString() ?? '0',
        campaigns: campaigns,
        stories: stories,
        killSwitch: false,
      );
    }

    final now = DateTime.now();
    final campaigns = <AdvertisingCampaign>[];
    for (final key in ['banners', 'promotions', 'announcements']) {
      final raw = _configuration.content[key];
      if (raw is! List) continue;
      for (var index = 0; index < raw.length; index++) {
        final item = raw[index];
        if (item is! Map) continue;
        final map = Map<String, Object?>.from(item);
        final title = map['title'];
        if (title is! String || title.trim().isEmpty) continue;
        campaigns.add(
          AdvertisingCampaign(
            id: map['id'] is String ? map['id'] as String : '$key-$index',
            title: title,
            description: map['body'] is String
                ? map['body'] as String
                : map['message'] is String
                ? map['message'] as String
                : '',
            placement: key == 'banners'
                ? AdvertisingPlacement.hero
                : key == 'promotions'
                ? AdvertisingPlacement.campaign
                : AdvertisingPlacement.department,
            priority: map['priority'] is int ? map['priority'] as int : index,
            media: const AdvertisingMedia(
              creativeType: AdvertisingCreativeType.unsupported,
            ),
            cta: const AdvertisingCta(type: AdvertisingCtaType.unsupported),
            branchIds: const [],
            validUntil: map['valid_until'] is String
                ? DateTime.tryParse(map['valid_until'] as String)
                : null,
          ),
        );
      }
    }
    return AdvertisingManifest(
      schemaVersion: 1,
      publishRevision: 'mobile-config',
      campaigns: campaigns
          .where(
            (campaign) =>
                campaign.validUntil == null ||
                now.isBefore(campaign.validUntil!),
          )
          .toList(),
      stories: const [],
      killSwitch:
          _configuration.content['advertising_kill_switch'] == true ||
          _configuration.content['kill_switch'] == true,
    );
  }

  @override
  Future<void> recordEvent(AdvertisingEvent event) async {}

  @override
  Future<AdvertisingAttribution?> requestAttribution({
    required int campaignId,
    required int branchId,
    required String placement,
  }) async => null;
}

class DemoAdvertisingRepository implements AdvertisingRepository {
  const DemoAdvertisingRepository();

  @override
  Future<AdvertisingManifest> fetchManifest({
    String? branchId,
    String languageCode = 'en',
  }) async => const AdvertisingManifest(
    schemaVersion: 1,
    publishRevision: '0',
    campaigns: [],
    stories: [],
    killSwitch: true,
  );

  @override
  Future<void> recordEvent(AdvertisingEvent event) async {}

  @override
  Future<AdvertisingAttribution?> requestAttribution({
    required int campaignId,
    required int branchId,
    required String placement,
  }) async => null;
}

class DedicatedAdvertisingRepository implements AdvertisingRepository {
  DedicatedAdvertisingRepository({
    required Dio dio,
    required SecureTokenStore tokenStore,
  }) : _dio = dio,
       _tokenStore = tokenStore,
       _storage = const FlutterSecureStorage();

  final Dio _dio;
  final SecureTokenStore _tokenStore;
  final FlutterSecureStorage _storage;

  static const _cachePrefix = 'advertising_manifest_cache_';

  @override
  Future<AdvertisingManifest> fetchManifest({
    String? branchId,
    String languageCode = 'en',
  }) async {
    final token = await _tokenStore.readAccessToken();
    if (token == null || token.isEmpty) {
      return _emptyManifest(killSwitch: true);
    }

    final cacheKey =
        '$_cachePrefix${branchId ?? 'all'}_${languageCode.toLowerCase()}';
    final cached = await _readCache(cacheKey);
    final query = <String, Object?>{};
    if (branchId != null && int.tryParse(branchId) != null) {
      query['branch_id'] = int.parse(branchId);
    }
    if (languageCode.isNotEmpty) query['language'] = languageCode;

    final headers = <String, Object?>{
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };
    if (cached?.etag != null) {
      headers['If-None-Match'] = cached!.etag!;
    }

    try {
      final response = await _dio.get<Object?>(
        '/api/v1/mobile/advertising/manifest',
        queryParameters: query,
        options: Options(headers: headers),
      );
      if (response.data is! Map) {
        return _emptyManifest(killSwitch: true);
      }
      final manifest = _parseManifest(
        Map<String, Object?>.from(response.data as Map),
        etag: response.headers.value('etag'),
      );
      await _writeCache(
        cacheKey,
        manifest,
        Map<String, Object?>.from(response.data as Map),
      );
      return manifest;
    } on DioException catch (error) {
      if (error.response?.statusCode == 304 &&
          cached != null &&
          cached.isFresh) {
        return cached;
      }
      if (cached != null && cached.isFresh) return cached;
      return _emptyManifest(killSwitch: true);
    } on Exception {
      if (cached != null && cached.isFresh) return cached;
      return _emptyManifest(killSwitch: true);
    }
  }

  @override
  Future<void> recordEvent(AdvertisingEvent event) async {
    final token = await _tokenStore.readAccessToken();
    if (token == null || token.isEmpty) return;
    final campaignId = int.tryParse(event.campaignId);
    if (campaignId == null) return;

    final payload = <String, Object?>{
      'campaign_id': campaignId,
      'event_type': event.name == 'story_dismiss'
          ? 'dismiss'
          : event.name == 'story_completion'
          ? 'story_complete'
          : event.name == 'story_view'
          ? 'impression'
          : event.name,
      'dedup_key':
          event.dedupKey ??
          'app-${event.campaignId}-${event.name}-${event.occurredAt.microsecondsSinceEpoch}',
      'branch_id': event.branchId,
      'placement': event.placement,
      'language': event.language,
      'story_item_id': event.storyItemId,
    };
    try {
      await _dio.post<Object?>(
        '/api/v1/mobile/advertising/events',
        data: Map<String, Object?>.from(payload)
          ..removeWhere((key, value) => value == null),
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<AdvertisingAttribution?> requestAttribution({
    required int campaignId,
    required int branchId,
    required String placement,
  }) async {
    final token = await _tokenStore.readAccessToken();
    if (token == null || token.isEmpty) return null;
    try {
      final response = await _dio.post<Object?>(
        '/api/v1/mobile/advertising/campaigns/$campaignId/attribution',
        data: {'branch_id': branchId, 'placement': placement},
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.data is! Map) return null;
      final json = Map<String, Object?>.from(response.data as Map);
      final tokenValue = json['attribution_token'];
      final campaign = json['campaign_id'];
      final branch = json['branch_id'];
      final expiresAt = json['expires_at'];
      final expiresIn = json['expires_in'];
      if (tokenValue is! String ||
          campaign is! int ||
          branch is! int ||
          expiresAt is! String ||
          expiresIn is! int) {
        return null;
      }
      final expiry = DateTime.tryParse(expiresAt);
      if (expiry == null) return null;
      return AdvertisingAttribution(
        token: tokenValue,
        campaignId: campaign,
        branchId: branch,
        expiresAt: expiry,
        expiresIn: expiresIn,
      );
    } on DioException {
      return null;
    }
  }

  AdvertisingManifest _emptyManifest({required bool killSwitch}) =>
      AdvertisingManifest(
        schemaVersion: 1,
        publishRevision: '0',
        campaigns: const [],
        stories: const [],
        killSwitch: killSwitch,
        generatedAt: DateTime.now(),
        ttlSeconds: 300,
      );

  AdvertisingManifest _parseManifest(
    Map<String, Object?> json, {
    String? etag,
  }) {
    final schemaVersion = json['schema_version'];
    if (schemaVersion is! int || schemaVersion != 1) {
      return _emptyManifest(killSwitch: true);
    }
    final publishedRevision = json['published_revision'];
    final ttlSeconds = json['ttl_seconds'];
    final generatedAt = json['generated_at'];
    final killSwitch = json['kill_switch'] == true;
    if (killSwitch) {
      return AdvertisingManifest(
        schemaVersion: 1,
        publishRevision: publishedRevision is int
            ? publishedRevision.toString()
            : '0',
        campaigns: const [],
        stories: const [],
        killSwitch: true,
        generatedAt: generatedAt is String
            ? DateTime.tryParse(generatedAt)
            : null,
        ttlSeconds: ttlSeconds is int ? ttlSeconds : 300,
        etag: etag,
        cachedAt: DateTime.now(),
      );
    }

    final now = DateTime.now();
    final campaigns = <AdvertisingCampaign>[];
    final rawCampaigns = json['campaigns'];
    if (rawCampaigns is List) {
      for (final raw in rawCampaigns) {
        if (raw is! Map) continue;
        final campaign = _parseCampaign(Map<String, Object?>.from(raw), now);
        if (campaign != null) campaigns.add(campaign);
      }
    }
    campaigns.sort((a, b) => b.priority.compareTo(a.priority));

    final placements = (json['placements'] is List)
        ? (json['placements'] as List).whereType<String>().toList()
        : <String>[];

    final stories = <AdvertisingStory>[];
    for (final campaign in campaigns) {
      if (!campaign.placements.contains('OPENING_STORY')) continue;
      if (campaign.storySequence.length < 4) continue;
      final pages = campaign.storySequence.map((page) {
        return AdvertisingCampaign(
          id: 'campaign-${campaign.id}-page-${page.order}',
          campaignKey: campaign.campaignKey,
          revision: campaign.revision,
          title: page.title ?? campaign.title,
          description: page.body ?? campaign.description,
          placement: AdvertisingPlacement.story,
          priority: page.order,
          media: _mediaFromStoryPage(page),
          cta: campaign.cta,
          branchIds: page.branchIds.map((id) => id.toString()).toList(),
          validFrom: campaign.validFrom,
          validUntil: campaign.validUntil,
          placements: const ['OPENING_STORY'],
          languages: page.languages,
          dismissible: campaign.dismissible,
          skipEnabled: campaign.skipEnabled,
        );
      }).toList();
      stories.add(
        AdvertisingStory(id: 'campaign-${campaign.id}', pages: pages),
      );
    }

    return AdvertisingManifest(
      schemaVersion: 1,
      publishRevision: publishedRevision is int
          ? publishedRevision.toString()
          : '0',
      campaigns: campaigns,
      stories: stories,
      killSwitch: false,
      generatedAt: generatedAt is String
          ? DateTime.tryParse(generatedAt)
          : null,
      ttlSeconds: ttlSeconds is int ? ttlSeconds : 300,
      placements: placements,
      etag: etag,
      cachedAt: DateTime.now(),
    );
  }

  AdvertisingCampaign? _parseCampaign(Map<String, Object?> json, DateTime now) {
    final id = json['campaign_id'];
    final name = json['name'];
    if (id is! int || id < 1 || name is! String || name.trim().isEmpty) {
      return null;
    }
    final startAt = _dateTime(json['start_at']);
    final endAt = _dateTime(json['end_at']);
    if (startAt != null && now.isBefore(startAt)) return null;
    if (endAt != null && !now.isBefore(endAt)) return null;

    final branchIds = (json['branch_ids'] is List)
        ? (json['branch_ids'] as List)
              .whereType<int>()
              .map((id) => id.toString())
              .toList(growable: false)
        : const <String>[];
    final placements = (json['placements'] is List)
        ? (json['placements'] as List).whereType<String>().toList()
        : const <String>[];
    final languages = (json['languages'] is List)
        ? (json['languages'] as List).whereType<String>().toList()
        : const <String>[];
    final media = _parseMedia(json['media']);
    final cta = _parseCta(json['cta']);

    final tests = <AdvertisingTestReference>[];
    if (json['tests'] is List) {
      for (final raw in json['tests'] as List) {
        if (raw is! Map) continue;
        final test = Map<String, Object?>.from(raw);
        final testId = test['test_id'];
        final branchId = test['branch_id'];
        final testName = test['test_name'];
        final price = test['authoritative_price'];
        if (testId is int &&
            branchId is int &&
            testName is String &&
            price is num) {
          tests.add(
            AdvertisingTestReference(
              testId: testId,
              branchId: branchId,
              testName: testName,
              authoritativePrice: price.toDouble(),
              preparation: test['preparation'] is String
                  ? test['preparation'] as String
                  : null,
              turnaroundHours: test['turnaround_hours'] is int
                  ? test['turnaround_hours'] as int
                  : null,
              homeCollection: test['home_collection'] == true,
            ),
          );
        }
      }
    }

    final storySequence = <AdvertisingStoryPage>[];
    if (json['story_sequence'] is List) {
      for (final raw in json['story_sequence'] as List) {
        if (raw is! Map) continue;
        final page = Map<String, Object?>.from(raw);
        final order = page['order'];
        final assetId = page['asset_id'];
        final duration = page['duration_seconds'];
        if (order is int &&
            assetId is int &&
            duration is int &&
            duration >= 2 &&
            duration <= 15) {
          storySequence.add(
            AdvertisingStoryPage(
              order: order,
              assetId: assetId,
              durationSeconds: duration,
              title: page['title'] is String ? page['title'] as String : null,
              body: page['body'] is String ? page['body'] as String : null,
              branchIds: page['branch_ids'] is List
                  ? (page['branch_ids'] as List).whereType<int>().toList()
                  : const [],
              languages: page['languages'] is List
                  ? (page['languages'] as List).whereType<String>().toList()
                  : const [],
            ),
          );
        }
      }
      storySequence.sort((a, b) => a.order.compareTo(b.order));
    }

    return AdvertisingCampaign(
      id: id.toString(),
      campaignKey: json['campaign_key'] is String
          ? json['campaign_key'] as String
          : null,
      revision: json['revision'] is int ? json['revision'] as int : null,
      title: name,
      description: json['objective'] is String
          ? json['objective'] as String
          : '',
      placement: _placementFor(placements),
      priority: json['priority'] is int ? json['priority'] as int : 0,
      media: media.isEmpty
          ? const AdvertisingMedia(
              creativeType: AdvertisingCreativeType.unsupported,
            )
          : media.first,
      cta: cta,
      branchIds: branchIds,
      validFrom: startAt,
      validUntil: endAt,
      testRefs: tests,
      placements: placements,
      languages: languages,
      frequencyLimit: json['frequency_limit'] is int
          ? json['frequency_limit'] as int
          : null,
      distributionPercent: json['distribution_percent'] is int
          ? json['distribution_percent'] as int
          : null,
      dismissible: json['dismissible'] != false,
      skipEnabled: json['skip_enabled'] != false,
      ambassadors: _parseAmbassadors(json['ambassadors']),
      technologyShowcases: _parseTechnology(json['technology_showcases']),
      offers: _parseOffers(json['offers']),
      storySequence: storySequence,
    );
  }

  AdvertisingCta _parseCta(Object? raw) {
    if (raw is! Map) {
      return const AdvertisingCta(type: AdvertisingCtaType.unsupported);
    }
    final json = Map<String, Object?>.from(raw);
    final type = json['type'];
    if (type == 'INTERNAL_ROUTE') {
      final route = json['route'];
      if (route is String) {
        if (route == '/patient-portal/book-test') {
          return const AdvertisingCta(
            type: AdvertisingCtaType.booking,
            destination: '/patient-portal/book-test',
            label: 'View details',
          );
        }
        if (route == '/patient-portal/bookings') {
          return const AdvertisingCta(
            type: AdvertisingCtaType.booking,
            destination: 'activity',
            label: 'View bookings',
          );
        }
        if (route == '/patient-portal/reports') {
          return const AdvertisingCta(
            type: AdvertisingCtaType.testDetail,
            destination: '/patient-portal/reports',
            label: 'View reports',
          );
        }
        if (route == '/patient-portal/profile') {
          return const AdvertisingCta(
            type: AdvertisingCtaType.testDetail,
            destination: '/patient-portal/profile',
            label: 'View profile',
          );
        }
      }
    }
    if (type == 'HTTPS_URL') {
      final url = json['url'];
      if (url is String) {
        final uri = Uri.tryParse(url);
        if (uri != null &&
            uri.scheme == 'https' &&
            (uri.host == 'vaidyavihar.in' ||
                uri.host.endsWith('.vaidyavihar.in'))) {
          return AdvertisingCta(
            type: AdvertisingCtaType.https,
            destination: url,
            label: 'View details',
          );
        }
      }
    }
    if (type == 'CALL') {
      final phone = json['phone'];
      if (phone is String) {
        return AdvertisingCta(
          type: AdvertisingCtaType.call,
          destination: 'tel:$phone',
          label: 'Call',
        );
      }
    }
    if (type == 'MAP') {
      final branchId = json['branch_id'];
      if (branchId is int) {
        return AdvertisingCta(
          type: AdvertisingCtaType.branch,
          destination: branchId.toString(),
          label: 'Select branch',
        );
      }
    }
    return const AdvertisingCta(type: AdvertisingCtaType.unsupported);
  }

  AdvertisingPlacement _placementFor(List<String> placements) {
    if (placements.contains('OPENING_STORY')) {
      return AdvertisingPlacement.story;
    }
    if (placements.contains('TECHNOLOGY_SHOWCASE')) {
      return AdvertisingPlacement.technology;
    }
    if (placements.contains('DEPARTMENT_CARD')) {
      return AdvertisingPlacement.department;
    }
    if (placements.contains('CAMPAIGN_CARD')) {
      return AdvertisingPlacement.campaign;
    }
    return AdvertisingPlacement.hero;
  }

  List<AdvertisingMedia> _parseMedia(Object? raw) => _parseMediaValue(raw);

  List<AdvertisingMedia> _parseMediaValue(Object? raw) {
    if (raw is! List) return const [];
    final media = <AdvertisingMedia>[];
    for (final item in raw) {
      if (item is! Map) continue;
      final map = Map<String, Object?>.from(item);
      final url = map['url'];
      final mime = map['mime_type'];
      if (url is! String || mime is! String) continue;
      final resolved = _resolveMediaUrl(url);
      if (resolved == null) continue;
      if (mime.startsWith('image/')) {
        media.add(
          AdvertisingMedia(
            creativeType: AdvertisingCreativeType.image,
            imageUrl: resolved,
          ),
        );
      } else if (mime.startsWith('video/')) {
        media.add(
          AdvertisingMedia(
            creativeType: AdvertisingCreativeType.video,
            posterUrl: resolved,
          ),
        );
      }
    }
    return media;
  }

  String? _resolveMediaUrl(String value) {
    if (value.startsWith('/')) {
      final base = Uri.parse(_dio.options.baseUrl);
      return base.resolve(value).toString();
    }
    final uri = Uri.tryParse(value);
    if (uri == null ||
        uri.scheme != 'https' ||
        (uri.host != 'vaidyavihar.in' &&
            !uri.host.endsWith('.vaidyavihar.in'))) {
      return null;
    }
    return uri.toString();
  }

  AdvertisingMedia _mediaFromStoryPage(AdvertisingStoryPage page) =>
      const AdvertisingMedia(creativeType: AdvertisingCreativeType.unsupported);

  List<AdvertisingAmbassador> _parseAmbassadors(Object? raw) {
    if (raw is! List) return const [];
    final result = <AdvertisingAmbassador>[];
    for (final item in raw) {
      if (item is! Map) continue;
      final map = Map<String, Object?>.from(item);
      final id = map['id'];
      final name = map['display_name'];
      if (id is! int || name is! String) continue;
      result.add(
        AdvertisingAmbassador(
          id: id,
          displayName: name,
          biography: map['biography'] is String
              ? map['biography'] as String
              : null,
          media: _parseMediaValue(map['media']),
          branchIds: map['branch_ids'] is List
              ? (map['branch_ids'] as List).whereType<int>().toList()
              : const [],
        ),
      );
    }
    return result;
  }

  List<AdvertisingTechnology> _parseTechnology(Object? raw) {
    if (raw is! List) return const [];
    final result = <AdvertisingTechnology>[];
    for (final item in raw) {
      if (item is! Map) continue;
      final map = Map<String, Object?>.from(item);
      final id = map['id'];
      final name = map['name'];
      if (id is! int || name is! String) continue;
      result.add(
        AdvertisingTechnology(
          id: id,
          name: name,
          branchIds: map['branch_ids'] is List
              ? (map['branch_ids'] as List).whereType<int>().toList()
              : const [],
          specifications: map['specifications'] is Map
              ? Map<String, Object?>.from(map['specifications'] as Map)
              : const {},
          media: _parseMediaValue(map['media']),
        ),
      );
    }
    return result;
  }

  List<AdvertisingOffer> _parseOffers(Object? raw) {
    if (raw is! List) return const [];
    final result = <AdvertisingOffer>[];
    for (final item in raw) {
      if (item is! Map) continue;
      final map = Map<String, Object?>.from(item);
      final id = map['id'];
      final title = map['title'];
      if (id is! int || title is! String) continue;
      result.add(
        AdvertisingOffer(
          id: id,
          title: title,
          description: map['description'] is String
              ? map['description'] as String
              : null,
          terms: map['terms'] is String ? map['terms'] as String : null,
          branchIds: map['branch_ids'] is List
              ? (map['branch_ids'] as List).whereType<int>().toList()
              : const [],
        ),
      );
    }
    return result;
  }

  DateTime? _dateTime(Object? value) =>
      value is String ? DateTime.tryParse(value) : null;

  Future<AdvertisingManifest?> _readCache(String key) async {
    final raw = await _storage.read(key: key);
    if (raw == null) return null;
    try {
      final json = jsonDecode(raw);
      if (json is! Map) return null;
      final payload = json['payload'];
      if (payload is! Map) return null;
      final manifest = _parseManifest(
        Map<String, Object?>.from(payload),
        etag: json['etag'] is String ? json['etag'] as String : null,
      );
      final cachedAt = json['cached_at'] is String
          ? DateTime.tryParse(json['cached_at'] as String)
          : null;
      if (cachedAt == null) return null;
      return manifest.copyWith(cachedAt: cachedAt);
    } on Exception {
      return null;
    }
  }

  Future<void> _writeCache(
    String key,
    AdvertisingManifest manifest,
    Map<String, Object?> payload,
  ) async {
    final json = {
      'payload': payload,
      'etag': manifest.etag,
      'cached_at': manifest.cachedAt?.toUtc().toIso8601String(),
    };
    await _storage.write(key: key, value: jsonEncode(json));
  }
}

final advertisingRepositoryProvider = Provider<AdvertisingRepository>((ref) {
  if (AppEnvironment.demoMode) return const DemoAdvertisingRepository();
  if (!AppEnvironment.liveApiEnabled) {
    throw StateError('Advertising live API is not configured.');
  }
  return DedicatedAdvertisingRepository(
    dio: ref.watch(apiClientProvider).dio,
    tokenStore: ref.watch(secureTokenStoreProvider),
  );
});

final advertisingManifestProvider =
    FutureProvider.family<AdvertisingManifest, String>((ref, branchId) async {
      final repository = ref.watch(advertisingRepositoryProvider);
      return repository.fetchManifest(
        branchId: branchId.isEmpty ? null : branchId,
        languageCode: 'en',
      );
    });
