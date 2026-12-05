# Phase E: Secure Mobile API Foundation

## Status and boundary

Phase E adds an API-first client foundation; it does not connect to a verified
ERP. A read-only Desktop search found only this Flutter project in the checked
locations. No ERP source, deployed staging configuration, OpenAPI definition,
or approved mobile endpoint was available to verify. Consequently, every path
below is a proposal, no production or staging service was called, and live
patient workflows remain unavailable.

Phase D's local booking flow remains unchanged and demo-only. The app root
fails closed whenever `DEMO_MODE` is false, so it cannot present mock patient,
catalogue, branch, report, or booking data as live data. The API repository
adapters are foundations for a future approved integration; they are not yet
connected to the existing screens.

## Environment boundary

- `DEMO_MODE` defaults to `true`. Demo mode uses synthetic local data and does
  not send login or OTP data.
- Live repository providers require all of `DEMO_MODE=false`,
  `MOBILE_API_CONTRACT=approved_v1`, and a valid `API_BASE_URL`.
- Staging and production URLs must use HTTPS. HTTP is accepted only for
  development loopback addresses (`localhost`, `127.0.0.1`, or `::1`).
- The app UI remains blocked in non-demo builds until the mobile API contract
  is verified and the screens have been migrated to API-backed state. Setting
  the defines above is not sufficient to make this build a production app.
- Do not put credentials in `API_BASE_URL`, Dart defines committed to source,
  or `.env` files.

Example local demo run:

```sh
flutter run --dart-define=APP_ENV=development --dart-define=DEMO_MODE=true
```

An approved non-production contract will be required before enabling live API
testing. No live command or endpoint is provided while the backend contract is
unverified.

## Proposed endpoint and response contracts

These are adapter assumptions, not verified ERP APIs. The backend team must
publish and approve OpenAPI schemas, error codes, authorization rules, OTP
policy, and data-retention requirements before implementation is enabled.

| Purpose | Proposed endpoint | Expected response |
| --- | --- | --- |
| Patient sign-in | `POST /api/v1/mobile/auth/patient/session` | `accessToken`, `refreshToken` |
| Request guest OTP | `POST /api/v1/mobile/auth/guest/otp-challenges` | `challengeId`, ISO-8601 `expiresAt` |
| Verify guest OTP | `POST /api/v1/mobile/auth/guest/otp-challenges/verify` | `accessToken`, `refreshToken` |
| Refresh session | `POST /api/v1/mobile/auth/sessions/refresh` | Rotated `accessToken`, `refreshToken` |
| Revoke session | `POST /api/v1/mobile/auth/sessions/revoke` | Successful revocation response |
| Patient profile | `GET /api/v1/mobile/patient/profile` | `patientId`, `displayName`, `mobileNumber` |
| Branches | `GET /api/v1/mobile/branches` | `{ "items": [...] }` with typed branch fields |
| Diagnostic catalog | `GET /api/v1/mobile/catalog` | `{ "items": [...] }` with typed service fields |

Patient identity must be derived and authorized by the backend, never trusted
from a client-supplied patient ID. The guest OTP challenge must be
server-generated, short-lived, single-use, and rate-limited by the backend.
The server must return stable errors for expired challenges and rate limits.

## Client behavior

- `ApiClient` validates base URLs, applies connection/send/receive timeouts,
  and retries only safe `GET`/`HEAD` requests, at most twice, for connection
  errors or HTTP 502/503/504. It never automatically retries a `POST`.
- API failures are reduced to safe, user-facing messages; server response
  bodies and credentials are not copied into logs.
- API adapters parse required fields and reject malformed response shapes
  rather than silently filling missing patient or catalogue data.
- The patient profile request uses the access token from secure storage. On a
  401 response, it coordinates one refresh operation and retries the safe
  profile `GET` once. Refresh failure clears both local tokens.
- Sign-out attempts server-side revocation, then clears both local tokens even
  when the server request fails. Passwords and OTP codes are never persisted.
- OTP expiry and rate limiting remain server-authoritative. The UI displays
  challenge expiry and maps HTTP 410/429 to safe messages; the client does not
  attempt to bypass server limits.
- Demo guest access is explicitly labeled and does not request, save, send, or
  verify a mobile number or OTP.

## Security and privacy

- No real patient records, reports, passwords, tokens, phone numbers, private
  keys, or signing files were added.
- Access and refresh tokens use `flutter_secure_storage`; no token or password
  is printed by application logging.
- Existing `.gitignore` rules exclude `.env*`, keystores, local Android
  configuration, Flutter build output, and machine caches.
- A previously exposed global Git `user.password` configuration entry was
  removed without printing its value. If it contained a valid GitHub token,
  revoke that token through GitHub account settings; removing local config
  cannot revoke a token at GitHub.

## Verification

Validation results are recorded in [the progress tracker](PROGRESS_TRACKER.md)
after the Phase E implementation checks complete.

## Required before live rollout

1. Locate and obtain access to the separately maintained ERP repository and
   an approved non-production environment.
2. Verify the authentication, patient ownership, branch/catalogue visibility,
   OTP, refresh/revocation, rate-limit, and error contracts with backend
   owners; publish OpenAPI and test fixtures.
3. Complete security and privacy review, including token rotation, session
   revocation, audit logging, retention, consent, and patient-data access.
4. Bind the existing screens to asynchronous API repositories and add
   loading/empty/error states before removing the non-demo startup gate.
5. Test against a controlled staging backend with synthetic accounts only.
