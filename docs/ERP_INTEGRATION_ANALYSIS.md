# ERP Integration Analysis

## Evidence boundary

The ERP repository is separate and was not available in this workspace. The capabilities and security findings below are **reported by the project brief**, not verified against source, deployed configuration, or live APIs. Do not treat endpoint names or schemas in this document as implemented.

## Reported existing capabilities to verify

| Domain | Reported ERP capability | Integration position |
|---|---|---|
| Branches and operations | Multi-branch, branch management, staff | Reuse branch/service data only through authorized mobile APIs; enforce branch scope on the server. |
| Patient and identity | Patient registration and management | Resolve duplicate patient/profile models and define a canonical identity before account linking. |
| Diagnostics | Catalogue, laboratory systems, reports, imaging records | Reuse validated business services; verify release state, ownership, retention, and secure file delivery. |
| Booking | Appointments and billing | Verify slot locking, idempotency, cancellation/refund policy, and consistent patient identity. |
| Finance | Payments, accounting | Keep payment status server-authoritative; verify gateway callbacks and reconciliation. |
| Inventory | Inventory | Do not assume it is a licensed pharmacy catalogue or dispensing system. |

## Proposed integration boundary

Introduce a versioned mobile API boundary, proposed as `/api/v1/mobile`. It should call existing domain services rather than duplicate their logic or expose unsafe legacy routes. The Flutter application consumes OpenAPI-reviewed contracts; mock repositories are used before secure staging integration.

## Required verification

1. Inspect the ERP source, routes, dependencies, migrations, auth flows, and deployment configuration in a non-production review.
2. Map existing patient and appointment tables and determine which records are authoritative.
3. Inventory route registration and authorization dependencies, with negative cross-patient and cross-branch tests.
4. Verify report storage, encryption, object authorization, expiration, and audit trails.
5. Verify OTP provider, password hashing, JWT secret management, session expiry/revocation, rate limits, and payment webhook signatures.
6. Publish reviewed OpenAPI contracts and a staging environment with synthetic data.

## Reported security findings (unverified)

The brief reports plaintext password comparisons/legacy insecure storage, hardcoded OTPs, a default JWT secret fallback, a potential payment webhook signature bypass, weak report ownership checks, permanent patient tokens, duplicate identity/appointment models, inconsistent branch authorization, uncertain medical-file protections, inconsistent rate limiting, and unregistered mobile API modules. Treat each as a release blocker until source review and tests prove remediation. Do not use the affected legacy routes or connect to production patient APIs.

## New services likely required

Secure mobile authentication/session lifecycle, guest OTP and isolated guest booking, account activation, explicit family/dependent consent, doctor credential and schedule management, telemedicine session orchestration, e-prescriptions, pharmacy licensing and pharmacist review, inventory reservation/dispensing, delivery assignment, privacy-safe notifications, support, consent/audit services, and any AI workflow require new or verified backend capabilities. Availability is **open**, not assumed.

## Open questions

- Which ERP team owns the API and security remediation?
- Is a non-production environment available with synthetic data?
- Which payment provider and webhook implementation are currently used?
- Where are report/image files stored, and is there a PACS/DICOM service?
- Which service is authoritative for patient identity and booking status?
