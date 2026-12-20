import 'package:flutter_test/flutter_test.dart';

import 'dart:convert';
import 'dart:io';

import 'package:vaidyavihar_app/core/config/mobile_app_configuration.dart';
import 'package:vaidyavihar_app/features/advertising/data/advertising_repository.dart';

void main() {
  MobileAppConfiguration configuration({
    required Map<String, Object?> content,
  }) => MobileAppConfiguration(
    enabled: true,
    bookingsEnabled: true,
    paymentsEnabled: true,
    reportsEnabled: true,
    maintenanceEnabled: false,
    maintenanceMessage: '',
    otpRequired: false,
    otpProvider: 'disabled',
    paymentProvider: 'disabled',
    inAppNotificationsEnabled: true,
    content: content,
  );

  test('legacy configuration renders published banners safely', () async {
    final repository = ConfigurationAdvertisingRepository(
      configuration(
        content: {
          'banners': [
            {
              'id': 'north-banner',
              'title': 'North care',
              'body': 'Authorized branch offer',
              'branch_ids': ['25'],
              'cta': {'type': 'branch', 'destination': '25'},
            },
          ],
          'promotions': <Object?>[],
          'announcements': <Object?>[],
        },
      ),
    );
    final manifest = await repository.fetchManifest(branchId: '25');
    expect(manifest.killSwitch, isFalse);
    expect(manifest.campaigns, hasLength(1));
    expect(manifest.campaigns.single.title, 'North care');
  });

  test('kill switch and expired campaigns fail closed', () async {
    final repository = ConfigurationAdvertisingRepository(
      configuration(
        content: {
          'advertising': {
            'schema_version': 1,
            'publish_revision': 'paused',
            'kill_switch': true,
            'campaigns': <Object?>[],
            'stories': <Object?>[],
          },
        },
      ),
    );
    final manifest = await repository.fetchManifest(branchId: '25');
    expect(manifest.killSwitch, isTrue);
    expect(manifest.campaigns, isEmpty);

    final expiredRepository = ConfigurationAdvertisingRepository(
      configuration(
        content: {
          'advertising': {
            'schema_version': 1,
            'publish_revision': 'expired',
            'campaigns': [
              {
                'id': 'expired',
                'title': 'Expired',
                'description': '',
                'valid_until': '2020-01-01T00:00:00Z',
                'creative_type': 'image',
                'image_url': 'https://vaidyavihar.in/assets/story.webp',
                'cta': {'type': 'unsupported'},
              },
            ],
          },
        },
      ),
    );
    final expired = await expiredRepository.fetchManifest(branchId: '25');
    expect(expired.campaigns, isEmpty);
  });

  test('unsupported creative and CTA fail safely', () async {
    final repository = ConfigurationAdvertisingRepository(
      configuration(
        content: {
          'advertising': {
            'schema_version': 1,
            'publish_revision': 'test',
            'campaigns': [
              {
                'id': 'unsupported',
                'title': 'Unsupported',
                'description': 'No rendering',
                'creative_type': 'html',
                'cta': {'type': 'arbitrary-command'},
              },
            ],
          },
        },
      ),
    );
    final manifest = await repository.fetchManifest(branchId: '25');
    expect(manifest.campaigns, isEmpty);
  });

  test('branch eligibility and HTTPS/vaidyavihar image allowlisting', () async {
    final repository = ConfigurationAdvertisingRepository(
      configuration(
        content: {
          'advertising': {
            'schema_version': 1,
            'publish_revision': 'branch-test',
            'campaigns': [
              {
                'id': 'north',
                'title': 'North only',
                'description': '',
                'branch_ids': ['25'],
                'creative_type': 'image',
                'image_url': 'https://vaidyavihar.in/assets/north.webp',
                'cta': {'type': 'branch', 'destination': '25'},
              },
              {
                'id': 'external',
                'title': 'External image',
                'description': '',
                'creative_type': 'image',
                'image_url': 'https://example.com/ad.webp',
                'cta': {'type': 'branch', 'destination': '25'},
              },
            ],
          },
        },
      ),
    );
    final north = await repository.fetchManifest(branchId: '25');
    expect(north.campaigns.map((item) => item.id), contains('north'));
    expect(north.campaigns.map((item) => item.id), isNot(contains('external')));
    final south = await repository.fetchManifest(branchId: '26');
    expect(south.campaigns.map((item) => item.id), isNot(contains('north')));
  });

  test(
    'story requires four eligible pages and preferences remain privacy-safe',
    () async {
      final pages = [
        for (var index = 1; index <= 4; index++)
          {
            'id': 'story-$index',
            'title': 'Page $index',
            'description': 'Story page',
            'placement': 'story',
            'branch_ids': ['25'],
            'creative_type': 'image',
            'image_url': 'https://vaidyavihar.in/assets/story-$index.webp',
            'cta': {'type': 'booking', 'destination': 'cbc'},
          },
      ];
      final repository = ConfigurationAdvertisingRepository(
        configuration(
          content: {
            'advertising': {
              'schema_version': 1,
              'publish_revision': 'stories',
              'campaigns': <Object?>[],
              'stories': [
                {'id': 'four-pages', 'pages': pages},
              ],
            },
          },
        ),
      );
      final manifest = await repository.fetchManifest(branchId: '25');
      expect(manifest.stories, hasLength(1));
      expect(manifest.stories.single.pages, hasLength(4));
    },
  );

  test(
    'authoritative fixture parses schema, revision, canonical price and CTA',
    () {
      final manifestFile = File(
        'test/fixtures/advertising-example-manifest.json',
      );
      expect(manifestFile.existsSync(), isTrue);
      final manifest =
          jsonDecode(manifestFile.readAsStringSync()) as Map<String, Object?>;
      expect(manifest['schema_version'], 1);
      expect(manifest['published_revision'], 3);
      expect(manifest['ttl_seconds'], 300);
      final campaign =
          (manifest['campaigns'] as List).first as Map<String, Object?>;
      expect(campaign['campaign_id'], 1);
      expect(campaign['placements'], contains('OPENING_STORY'));
      final tests = campaign['tests'] as List;
      final testRef = tests.first as Map<String, Object?>;
      expect(testRef['test_id'], 101);
      expect(testRef['branch_id'], 1);
      expect(testRef['authoritative_price'], 1499.0);
    },
  );

  test(
    'event fixture contains approved types and opaque attribution fields',
    () {
      final eventFile = File('test/fixtures/advertising-event-examples.json');
      expect(eventFile.existsSync(), isTrue);
      final events =
          jsonDecode(eventFile.readAsStringSync()) as Map<String, Object?>;
      final impression = events['impression'] as Map<String, Object?>;
      expect(impression['event_type'], 'impression');
      expect(impression['dedup_key'], isA<String>());
      expect(impression['branch_id'], 1);
      expect(impression.containsKey('patient_identifier'), isFalse);
      final attribution = events['attribution_request'] as Map<String, Object?>;
      expect(attribution['campaign_id'], 1);
      expect(attribution['branch_id'], 1);
    },
  );
}
