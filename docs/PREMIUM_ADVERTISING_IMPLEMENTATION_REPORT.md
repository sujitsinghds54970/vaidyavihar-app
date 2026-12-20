# VaidyaVihar Premium Advertising Implementation Report

## Status

The advertising feature package and premium home integration are implemented
and the actual ERP advertising contract is implemented in the dedicated
repository. An advertising-contract staging APK was built successfully.

Oracle deployment has not yet exposed the dedicated manifest route:
an authenticated synthetic guest request to
`GET /api/v1/mobile/advertising/manifest` returned HTTP 404. This is a
deployment gap, not a client contract guess. Public health/configuration/
branch smoke checks continue to pass.

No production endpoint, campaign record or advertisement price was guessed.

The live application continues to use the existing approved Mobile API and
legacy CEO `banners`, `promotions` and `announcements` content as a typed,
fail-safe compatibility source. Unsupported dedicated-schema creatives and
CTAs are excluded.

## Implemented

- Typed advertising placement, creative, CTA, campaign, story and manifest models
- Demo fixture repository
- Existing mobile configuration compatibility repository
- HTTPS media allowlist under `vaidyavihar.in`
- Campaign expiry, branch eligibility and priority filtering
- Four-page-or-longer story parsing
- Kill-switch and unsupported-schema fail-close behavior
- Premium home hero/carousel, campaign cards and story entry
- Campaign detail screen
- Intentional story viewer with close/skip and page indicators
- CTA routing into existing test, branch, booking and engagement screens
- Privacy-safe local marketing preferences
- Bounded analytics queue with event deduplication
- Existing transaction navigation remains separate from advertising

## Verification

The focused advertising suite passed:

- Legacy published banner parsing
- Kill switch
- Expired campaign exclusion
- Unsupported creative/CTA exclusion
- Branch eligibility
- Approved HTTPS media allowlisting
- Four-page story parsing

Additional source-level checks:

- `dart analyze` advertising data/domain/presentation files
- `dart analyze test/advertising_test.dart`
- Advertising test suite: 7/7 passed
- Actual manifest fixture and event fixture tests: passed
- Oracle public smoke: health/configuration/branches HTTP 200

The build environment was repaired in the original workspace:

- Flutter: 3.50.1
- Dart: 3.14.0
- Java: Temurin 17.0.21.1
- Gradle: 9.5.0
- Release manifest merge: passed
- Release resource merge: passed
- Signed staging APK build: passed

The signed APK was installed on `emulator-5554` and launched successfully.
Guest access opened a clean Home screen with no advertising placeholder or
fake promotion. The live Oracle branch catalog and booking screens remained
available.

The complete shared Flutter suite and full build process could not be completed
because the shared workspace's Flutter/Gradle processes repeatedly stalled
before test/build output. The manifest merge was verified independently with
`processReleaseMainManifest`.

## Not claimed as live verified

The following require the ERP Agent's verified advertising contract and/or
published synthetic campaign fixtures:

- Dedicated advertising manifest endpoint and ETag
- Publish revision and cache TTL semantics
- Actual campaign update/pause/withdraw behavior
- Ambassador and video creatives
- Real visible-impression measurement convention
- Backend analytics event submission contract
- Reversible CEO campaign publish window
- Oracle Android screenshots of the advertising surfaces
- Live dedicated manifest and synthetic campaign evidence

No campaign price, facility photograph, celebrity endorsement or medical claim
was invented.

## Media and privacy behavior

- Public media URLs must use HTTPS under `vaidyavihar.in`.
- Expired, paused, withdrawn or unsupported content is hidden.
- Story viewer is user-triggered and has close/skip controls.
- Analytics queue is privacy-safe and bounded.
- Patient names, phones, report contents and authentication tokens are not
  placed in advertising analytics.
- Personalized marketing and promotional stories are opt-out controls.

## APK state

The dedicated-contract signed staging APK is available at:

- `build/app/outputs/flutter-apk/vaidyavihar-advertising-contract-staging-1.0.0.apk`
- Package: `com.vaidyavihar.app.staging`
- Version: `1.0.0+1`
- Size: 21,336,300 bytes
- SHA-256: `f3ed5b25f3e9d0f97a10cc5267be8198a3f266a93a56f51f70289ec5c7154682`
- APK Signature Scheme v2: verified
- Certificate SHA-256:
  `b0a15172c7bba22402fe48587a87065e96a90d7315f17c0e3925bead85a03edd`

This APK includes the source implementation, but the dedicated live advertising
manifest remains a server-contract dependency.
