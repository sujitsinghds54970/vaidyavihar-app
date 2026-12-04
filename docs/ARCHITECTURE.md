# Proposed Architecture

## Principles

- Flutter client communicates only with versioned HTTPS APIs; never connect directly to PostgreSQL.
- Backend authorization is authoritative. Never trust client-supplied patient, role, branch, or account identifiers as authorization.
- Separate presentation, application/state, domain rules, and data/API access. Keep features independently testable.
- Reuse validated ERP business services; do not duplicate ERP logic in the app.
- Use mock repositories until API contracts and staging security are approved.
- Build for reliable low-bandwidth use without offline caching of sensitive medical content by default.

## Client architecture

**Implemented foundation:** feature-first vertical slices with a thin shared core. Riverpod manages state and dependencies; `go_router` handles navigation and deep links. Dio is reserved for future reviewed API integration. Keep business rules in application/domain code rather than widgets, and use mock repositories until API contracts and staging security are approved.

```text
lib/
  main.dart
  app/
    app.dart
    app_router.dart
  core/
    config/
    errors/
    localization/
    network/
    security/
    theme/
  shared/
    widgets/
  features/
    authentication/
      data/
      domain/
      application/
      presentation/
    branches/
    diagnostics/
    bookings/
```

Add a feature only when it is part of an approved milestone. Avoid a global models/utilities layer; keep domain types close to the owning feature and extract shared code only when genuinely shared.

## Backend boundary

**Proposed:** `/api/v1/mobile` API facade over existing application/domain services. API version, endpoints, schemas, and service availability are not verified. OpenAPI is the approved contract source after ERP review. Use repositories as the seam between mock data and network data.

## Data and reliability

- Network: TLS, explicit connection/receive timeouts, typed API failures, cancellation where useful, bounded pagination.
- Retries only for safe/idempotent operations; booking/payment mutations require server idempotency.
- Cache non-sensitive discovery data only with expiry and invalidation policy; do not persist reports or tokens in ordinary preferences.
- Token/session storage uses platform secure storage; server supports expiry, refresh/revocation and device/session lifecycle.
- Redact credentials, tokens, OTPs, patient identifiers, report content, and sensitive query/body data from logs and analytics.

## Proposed minimal workspace structure

```text
android/
ios/
assets/
docs/
  *.md
lib/
  app/
  core/
  shared/
  features/
test/
integration_test/
pubspec.yaml
```

Only create Flutter-generated platform folders and files after the SDK, package identifier, and workspace location are approved.
