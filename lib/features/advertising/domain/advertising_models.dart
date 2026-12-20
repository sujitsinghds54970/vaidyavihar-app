enum AdvertisingPlacement { hero, campaign, department, story, technology }

enum AdvertisingCreativeType { image, video, unsupported }

enum AdvertisingCtaType {
  testDetail,
  department,
  packageDetail,
  branch,
  booking,
  offer,
  call,
  https,
  unsupported,
}

class AdvertisingMedia {
  const AdvertisingMedia({
    required this.creativeType,
    this.imageUrl,
    this.posterUrl,
  });

  final AdvertisingCreativeType creativeType;
  final String? imageUrl;
  final String? posterUrl;

  bool get hasImage => imageUrl != null && imageUrl!.trim().isNotEmpty;
}

class AdvertisingCta {
  const AdvertisingCta({
    required this.type,
    this.destination,
    this.label = 'View details',
  });

  final AdvertisingCtaType type;
  final String? destination;
  final String label;
}

class AdvertisingCampaign {
  const AdvertisingCampaign({
    required this.id,
    this.campaignKey,
    this.revision,
    required this.title,
    required this.description,
    required this.placement,
    required this.priority,
    required this.media,
    required this.cta,
    required this.branchIds,
    this.subtitle,
    this.terms,
    this.serviceId,
    this.packageId,
    this.department,
    this.validFrom,
    this.validUntil,
    this.attributionToken,
    this.startAt,
    this.endAt,
    this.testRefs = const [],
    this.placements = const [],
    this.languages = const [],
    this.frequencyLimit,
    this.distributionPercent,
    this.dismissible = true,
    this.skipEnabled = true,
    this.ambassadors = const [],
    this.technologyShowcases = const [],
    this.offers = const [],
    this.storySequence = const [],
  });

  final String id;
  final String? campaignKey;
  final int? revision;
  final String title;
  final String description;
  final String? subtitle;
  final AdvertisingPlacement placement;
  final int priority;
  final AdvertisingMedia media;
  final AdvertisingCta cta;
  final List<String> branchIds;
  final String? terms;
  final String? serviceId;
  final String? packageId;
  final String? department;
  final DateTime? validFrom;
  final DateTime? validUntil;
  final String? attributionToken;
  final DateTime? startAt;
  final DateTime? endAt;
  final List<AdvertisingTestReference> testRefs;
  final List<String> placements;
  final List<String> languages;
  final int? frequencyLimit;
  final int? distributionPercent;
  final bool dismissible;
  final bool skipEnabled;
  final List<AdvertisingAmbassador> ambassadors;
  final List<AdvertisingTechnology> technologyShowcases;
  final List<AdvertisingOffer> offers;
  final List<AdvertisingStoryPage> storySequence;

  bool isEligible({required DateTime now, required String? branchId}) {
    if (validFrom != null && now.isBefore(validFrom!)) return false;
    if (validUntil != null && !now.isBefore(validUntil!)) return false;
    if (branchIds.isNotEmpty &&
        (branchId == null || !branchIds.contains(branchId))) {
      return false;
    }
    return true;
  }
}

class AdvertisingTestReference {
  const AdvertisingTestReference({
    required this.testId,
    required this.branchId,
    required this.testName,
    required this.authoritativePrice,
    this.preparation,
    this.turnaroundHours,
    this.homeCollection = false,
  });

  final int testId;
  final int branchId;
  final String testName;
  final double authoritativePrice;
  final String? preparation;
  final int? turnaroundHours;
  final bool homeCollection;
}

class AdvertisingAmbassador {
  const AdvertisingAmbassador({
    required this.id,
    required this.displayName,
    this.biography,
    this.media = const [],
    this.branchIds = const [],
  });

  final int id;
  final String displayName;
  final String? biography;
  final List<AdvertisingMedia> media;
  final List<int> branchIds;
}

class AdvertisingTechnology {
  const AdvertisingTechnology({
    required this.id,
    required this.name,
    this.branchIds = const [],
    this.specifications = const {},
    this.media = const [],
  });

  final int id;
  final String name;
  final List<int> branchIds;
  final Map<String, Object?> specifications;
  final List<AdvertisingMedia> media;
}

class AdvertisingOffer {
  const AdvertisingOffer({
    required this.id,
    required this.title,
    this.description,
    this.terms,
    this.branchIds = const [],
  });

  final int id;
  final String title;
  final String? description;
  final String? terms;
  final List<int> branchIds;
}

class AdvertisingStoryPage {
  const AdvertisingStoryPage({
    required this.order,
    required this.assetId,
    required this.durationSeconds,
    this.title,
    this.body,
    this.branchIds = const [],
    this.languages = const [],
  });

  final int order;
  final int assetId;
  final int durationSeconds;
  final String? title;
  final String? body;
  final List<int> branchIds;
  final List<String> languages;
}

class AdvertisingStory {
  const AdvertisingStory({required this.id, required this.pages});

  final String id;
  final List<AdvertisingCampaign> pages;
}

class AdvertisingAttribution {
  const AdvertisingAttribution({
    required this.token,
    required this.campaignId,
    required this.branchId,
    required this.expiresAt,
    required this.expiresIn,
  });

  final String token;
  final int campaignId;
  final int branchId;
  final DateTime expiresAt;
  final int expiresIn;
}

class AdvertisingManifest {
  const AdvertisingManifest({
    required this.schemaVersion,
    required this.publishRevision,
    required this.campaigns,
    required this.stories,
    required this.killSwitch,
    this.generatedAt,
    this.ttlSeconds = 300,
    this.placements = const [],
    this.etag,
    this.cachedAt,
  });

  final int schemaVersion;
  final String publishRevision;
  final List<AdvertisingCampaign> campaigns;
  final List<AdvertisingStory> stories;
  final bool killSwitch;
  final DateTime? generatedAt;
  final int ttlSeconds;
  final List<String> placements;
  final String? etag;
  final DateTime? cachedAt;

  bool get isFresh {
    final cached = cachedAt;
    if (cached == null) return false;
    return DateTime.now().isBefore(cached.add(Duration(seconds: ttlSeconds)));
  }

  AdvertisingManifest copyWith({DateTime? cachedAt}) => AdvertisingManifest(
    schemaVersion: schemaVersion,
    publishRevision: publishRevision,
    campaigns: campaigns,
    stories: stories,
    killSwitch: killSwitch,
    generatedAt: generatedAt,
    ttlSeconds: ttlSeconds,
    placements: placements,
    etag: etag,
    cachedAt: cachedAt ?? this.cachedAt,
  );
}
