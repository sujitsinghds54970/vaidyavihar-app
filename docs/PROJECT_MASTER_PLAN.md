# VaidyaVihar App — Project Master Plan

## Status and evidence labels

- **Reported:** supplied in the project brief; not independently verified against ERP source code.
- **Verified locally:** checked in the current workspace or local development environment.
- **Proposed:** recommended design, not an existing implementation or API.
- **Open:** requires owner, ERP, clinical, security, or legal confirmation.

## Understanding

VaidyaVihar App is a patient-first Flutter mobile client intended to complement the separate VaidyaVihar Diagnostic ERP. Android is the first release target; keep application code iOS-compatible. The app must use authenticated, versioned backend APIs and must never connect directly to PostgreSQL. Build diagnostics first; add clinical, pharmacy, and other regulated workflows only after their service, operational, and compliance dependencies are ready.

## Initial environment

- **Verified locally:** current development environment is Apple Silicon macOS 26.5.1; workspace is `/Users/sujitsingh/Desktop/vaidyavihar-app`.
- **Verified locally:** Flutter 3.50.1 stable and Dart 3.14.0 are installed. Git is installed, but this workspace has not been initialized as a Git repository.
- **Verified locally:** Android command-line tools are installed, but no Android SDK is configured (`ANDROID_HOME`/`ANDROID_SDK_ROOT` unset and `adb` unavailable). Java has no configured runtime. `flutter doctor -v` reports Android SDK missing, incomplete Xcode installation, and CocoaPods missing. Chrome and macOS desktop are detected.
- Initial workspace contained `.DS_Store` and the documentation baseline; the separate ERP source remains uninspected.

## Recommended first release

1. Establish verified ERP API/security baseline and a staging environment.
2. Build an Android-first diagnostic MVP with mock-backed UI until API approval.
3. Release only after authentication, patient ownership, branch isolation, report access, payment reconciliation, privacy, and operational support are verified.
4. First functional release scope: secure patient authentication and guest OTP booking; branch discovery and test catalogue; appointments; server-verified payment states; securely released reports; and home sample collection. Build the client against mock data first; real APIs remain separately gated on ERP security remediation and approved staging contracts.
5. Keep telemedicine, doctor consultation, e-prescriptions, pharmacy, medicine delivery, preventive/chronic care, and AI assistance in the modular product roadmap; do not implement regulated workflows before their backend, clinical, operational, and compliance reviews.

## Decisions confirmed

- Use the current Mac workspace: `/Users/sujitsingh/Desktop/vaidyavihar-app`.
- Application identifier: `com.vaidyavihar.app` (verify publisher ownership/availability before store release).
- State management: Riverpod.
- Android minimum: API 24 (Android 7.0) with Flutter 3.50.1; the requested API 23 was provisional and is below this toolchain's minimum. Reassess on upgrades.
- First functional release scope: authentication, guest OTP booking, branch/test discovery, appointments, payments, secure reports, and home sample collection. Build polished UI with mock data first; real integration is gated on security remediation and approved staging APIs.
- Future roadmap retains modular doctor/telemedicine, e-prescription, pharmacy, delivery, preventive/chronic care, and AI assistance features.
- Flutter foundation is initialized directly in the existing workspace with Riverpod, GoRouter, and Dio dependencies; static analysis and widget tests pass. Android device/build validation is blocked until Java and the Android SDK/platform tools are configured. iOS builds are blocked by incomplete Xcode/CocoaPods.
- Patient-facing screens and live API integration have not been implemented. Use mock data for the next UI milestone; never call legacy or production patient APIs before security remediation and staging approval.

## Still open

- Supported locale rollout and translation review ownership.
- ERP team's staging/API/security remediation owner and timeline.
- Exact service availability, report release/access model, and home-collection operations.

See [ARCHITECTURE.md](./ARCHITECTURE.md), [SECURITY_REQUIREMENTS.md](./SECURITY_REQUIREMENTS.md), and [DEVELOPMENT_ROADMAP.md](./DEVELOPMENT_ROADMAP.md).
