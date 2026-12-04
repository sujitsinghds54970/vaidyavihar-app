# VaidyaVihar App

Android-first Flutter application for the VaidyaVihar patient experience, with iOS-compatible application code. The current patient flow is a mock-backed UI prototype; it is not connected to production or legacy systems.

## Development environment

The current development environment is Apple Silicon macOS 26.5.1. Verified tool versions: Flutter 3.50.1 stable, Dart 3.14.0, Temurin JDK 17.0.21, and Android SDK 36. `flutter doctor -v` passes Flutter and Android checks. Xcode is incomplete and CocoaPods is not installed, so iOS builds are not currently available.

Flutter 3.50.1 sets Android's minimum SDK to API 24. The initially requested API 23 was provisional and is below this Flutter toolchain's supported minimum.

## Run checks

```sh
flutter pub get
flutter analyze
flutter test
flutter doctor -v
flutter build apk --debug
```

## Project structure

- `lib/app/`: app root and GoRouter configuration.
- `lib/core/`: shared configuration, networking, security, errors, and UI helpers.
- `lib/features/`: feature-first modules for authentication demo, onboarding, home, diagnostics, bookings, activity, reports, home collection, profile, and support.
- `lib/l10n/`: English and Hindi localization resources.
- `docs/`: product, architecture, integration, security, UX, and roadmap documentation.
- `test/`: widget and flow tests.

Riverpod manages app and demo state; GoRouter owns navigation. Dio is prepared for future reviewed API integration. The app ID is `com.vaidyavihar.app`.

The Home, Explore, and Service Details screens use local illustrated
placeholders rather than facility or clinician photography. See the
[asset manifest](docs/ASSET_MANIFEST.md) for sources and replacement requirements.
The new screen copy is currently English; the existing English/Hindi navigation
and demo notice remain localized.

## Security boundary

OTP, booking, payment, catalog, branch, and report data are simulated or synthetic. Nothing is sent to a real OTP provider, payment gateway, ERP, or patient API. Do not connect to legacy ERP patient APIs or production systems until reported security issues are verified and resolved and reviewed staging API contracts are approved. The Flutter app must never connect directly to PostgreSQL.

See [Project Master Plan](docs/PROJECT_MASTER_PLAN.md), [Architecture](docs/ARCHITECTURE.md), and [Security Requirements](docs/SECURITY_REQUIREMENTS.md).
