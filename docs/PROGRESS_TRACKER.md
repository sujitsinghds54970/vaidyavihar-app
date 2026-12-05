# Progress Tracker

## Current milestone: Phase D demo diagnostic booking

### Implemented

- [x] Added a session-scoped, Riverpod-backed multi-service cart with duplicate prevention, removal, itemized totals, and a separate simulated home-collection fee.
- [x] Connected Explore and Service Details to the cart and booking flow.
- [x] Added branch-specific demo capabilities, sample date/time selection, and simulated home address/PIN entry.
- [x] Added a booking review gate, demo-only confirmation, and Activity upcoming/past grouping.
- [x] Added English and Hindi localization for Phase D cart and booking copy.
- [x] Added focused cart/pricing tests and expanded the end-to-end small-screen booking test.
- [x] `flutter analyze` passes with no issues; `flutter test --no-pub` passes (4 tests).
- [x] Built a fresh Android debug APK at `build/app/outputs/flutter-apk/app-debug.apk` (169,092,657 bytes).
- [ ] Verify device launch when an authorized Android device is connected.

See [Phase D booking documentation](PHASE_D_BOOKING.md) for the mock/live
capability boundary, proposed ERP API contracts, security requirements, and
limitations.

## Previous milestone: Phase A–C mock patient UI

### Completed

- [x] Initialized Flutter in the existing macOS workspace root; no nested app directory was created.
- [x] Configured Android and iOS identifiers as `com.vaidyavihar.app`; added Riverpod, GoRouter, and Dio.
- [x] Implemented feature-first patient UI for onboarding/demo access, home, branch and diagnostic discovery, booking/payment simulation, activity, report access boundaries, home collection, profile, notifications, and support.
- [x] Added English/Hindi localization resources, shared theme/core foundations, mock repositories, and a focused widget flow test.
- [x] Verified the guest demo flow can book and simulate payment while report history remains unavailable to guests.
- [x] `flutter analyze` passes with no issues.
- [x] `flutter test` passes (2 widget tests).
- [x] Changed Dart files were formatted.
- [x] `flutter doctor -v`: Flutter and Android toolchain checks pass with Flutter 3.50.1, Dart 3.14.0, Temurin JDK 17.0.21, and Android SDK 36.
- [x] Updated project documentation to reflect the current macOS environment, app structure, and mock-only security boundary.
- [x] Added reusable palette, code-drawn healthcare placeholders, and service cards; see [asset manifest](ASSET_MANIFEST.md).
- [x] Redesigned Home, Explore, and Service Details around the existing mock catalogue and booking routes. Imaging and ECG are explicitly unavailable in the demo.
- [x] Added phone-sized, enlarged-text coverage for the guest booking flow, carousel controls, unavailable services, and package navigation.

### Remaining / blocked

- [ ] Rebuild and test the redesigned UI on Android when at least 8–10 GiB of disk space is available. The previously built debug APK predates these UI changes.
- [ ] iOS build/device validation is blocked by incomplete Xcode and missing CocoaPods.
- [ ] Verify on the Samsung Galaxy A17. No physical device was connected for Phase A–C validation.
- [ ] Replace illustrative placeholders with approved, licensed photography; localize the newly added screen copy beyond English.
- [ ] Implement later booking, reports, profile, and notification redesigns. Live loading, error and image-cache behavior depend on future asynchronous data and approved assets.
- [ ] Review the separate ERP source and deployed non-production configuration.
- [ ] Verify and remediate reported ERP authentication, authorization, report, OTP, payment, rate-limit, storage, and API-registration risks.
- [ ] Approve staging API contracts and security review before implementing real authentication or patient API integration.
- [ ] Complete the full competitor benchmark and qualified legal/privacy review.

## Change boundary

All patient/catalogue/branch/booking/payment/report content in the app is synthetic or simulated. No live patient authentication, payment processing, ERP API, production database, or ERP repository was used or modified. Future roadmap modules remain documented for modular growth; they are not implemented in this milestone.
