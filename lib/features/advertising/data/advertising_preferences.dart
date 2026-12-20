import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AdvertisingPreferences {
  const AdvertisingPreferences({
    required this.storiesEnabled,
    required this.personalizedMarketingEnabled,
  });

  final bool storiesEnabled;
  final bool personalizedMarketingEnabled;
}

class AdvertisingPreferencesController
    extends Notifier<AdvertisingPreferences> {
  static const _storiesKey = 'advertising_stories_enabled';
  static const _personalizedKey = 'advertising_personalized_enabled';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  AdvertisingPreferences build() {
    _load();
    return const AdvertisingPreferences(
      storiesEnabled: true,
      personalizedMarketingEnabled: false,
    );
  }

  Future<void> _load() async {
    final stories = await _storage.read(key: _storiesKey);
    final personalized = await _storage.read(key: _personalizedKey);
    state = AdvertisingPreferences(
      storiesEnabled: stories == null ? true : stories == 'true',
      personalizedMarketingEnabled: personalized == 'true',
    );
  }

  Future<void> setStoriesEnabled(bool value) async {
    state = AdvertisingPreferences(
      storiesEnabled: value,
      personalizedMarketingEnabled: state.personalizedMarketingEnabled,
    );
    await _storage.write(key: _storiesKey, value: value.toString());
  }

  Future<void> setPersonalizedMarketingEnabled(bool value) async {
    state = AdvertisingPreferences(
      storiesEnabled: state.storiesEnabled,
      personalizedMarketingEnabled: value,
    );
    await _storage.write(key: _personalizedKey, value: value.toString());
  }
}

final advertisingPreferencesProvider =
    NotifierProvider<AdvertisingPreferencesController, AdvertisingPreferences>(
      AdvertisingPreferencesController.new,
    );

class AdvertisingAnalyticsQueue {
  AdvertisingAnalyticsQueue({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  static const _queueKey = 'advertising_analytics_queue';
  static const _maxEvents = 100;

  Future<void> record(Map<String, Object?> event) async {
    final raw = await _storage.read(key: _queueKey);
    List<Object?> decoded;
    if (raw == null) {
      decoded = <Object?>[];
    } else {
      final value = jsonDecode(raw);
      decoded = value is List ? value : <Object?>[];
    }
    final dedupKey = event['dedup_key'];
    final campaignId = event['campaign_id'];
    if (dedupKey is String && campaignId is int) {
      final duplicate = decoded.any((item) {
        if (item is! Map) return false;
        return item['dedup_key'] == dedupKey &&
            item['campaign_id'] == campaignId;
      });
      if (duplicate) return;
    }
    decoded.add(event);
    final bounded = decoded.length <= _maxEvents
        ? decoded
        : decoded.sublist(decoded.length - _maxEvents);
    await _storage.write(key: _queueKey, value: jsonEncode(bounded));
  }
}

final advertisingAnalyticsQueueProvider = Provider<AdvertisingAnalyticsQueue>(
  (ref) => AdvertisingAnalyticsQueue(),
);
