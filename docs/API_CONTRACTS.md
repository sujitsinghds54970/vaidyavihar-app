# Proposed Mobile API Contracts

## Status

Every route below is a **proposal**, not a verified ERP endpoint. Namespace proposal: `/api/v1/mobile`. Do not connect the client to production routes until the ERP audit, API review, and staging validation are complete. OpenAPI should become the source of truth after approval.

## Contract requirements

Every operation must define request/response schemas, validation, authentication, object and branch authorization, error codes, rate limits, audit events, privacy classification, and idempotency/retry behavior. Use stable IDs and UTC timestamps with explicit timezone presentation rules. Avoid returning unnecessary PHI.

| Method and proposed path | Auth | Key requirements |
|---|---|---|
| `POST /auth/patient/session` | Public, rate-limited | Patient ID/password; secure password verification; generic failure responses; short-lived access and revocable session. |
| `POST /auth/guest/otp` | Public, rate-limited | Phone and purpose; real provider; abuse controls; never reveal account existence. |
| `POST /auth/guest/otp/verify` | OTP challenge | Expiry, attempt limits, one-time use, throttling and audit. |
| `POST /auth/guest/bookings` | Verified guest challenge | Only permitted booking data; idempotency key; no historical patient-record access or implicit account linking. |
| `POST /auth/account-activation` | Verified challenge + activation policy | Explicit identity proofing and consent; no phone-only medical-record takeover. |
| `GET /branches` | Public/limited | Only patient-visible branch data and availability; pagination and serviceability. |
| `GET /branches/{branch_id}/tests` | Public/limited | Patient-visible catalogue, price and availability; enforce branch visibility. |
| `GET /availability` | Public/limited | Slot holds/expiry and concurrency semantics; no overbooking. |
| `POST /bookings` | Patient session or verified guest | Ownership, branch/service eligibility, idempotency and atomic capacity enforcement. |
| `GET /bookings` | Patient session | Server derives patient identity; never authorize from a supplied patient ID. |
| `POST /payments/intents` | Booking owner | Server-calculated amount; gateway tokenization; idempotency. |
| `POST /payments/webhooks/{provider}` | Gateway-signed service auth | Signature verification, replay defense, immutable event record and reconciliation. |
| `GET /reports` | Patient session | Released-only results; server-derived ownership and audit. |
| `POST /reports/{report_id}/access` | Patient session | Reauthorize each request; issue short-lived, scoped access; audit and rate limit. |

Doctor, telemedicine, prescription, pharmacy, delivery, family, and notifications endpoints are deferred until service ownership, compliance, data models, and workflows are approved.

## Error model (proposed)

Use a stable machine-readable error code, safe user-facing message, correlation/request ID, and field validation details where appropriate. Distinguish unauthenticated, forbidden, not-found, conflict/slot-unavailable, validation, rate-limit, and transient service errors without leaking whether another patient's record exists.

## Contract test gates

- OpenAPI schema validation and generated-client/model compatibility.
- Guest cannot read reports or prior bookings.
- Cross-patient and cross-branch access denied.
- Duplicate booking/payment requests are safe under retries.
- Expired/replayed OTP, payment webhook, and report link are rejected.
