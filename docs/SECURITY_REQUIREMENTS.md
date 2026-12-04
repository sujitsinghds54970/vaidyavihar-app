# Security and Privacy Requirements

## Release-blocking baseline

- No production patient API integration until reported ERP risks have been verified and remediated in a reviewed development/staging environment.
- TLS-only API access; secure secret management; no embedded service secrets.
- Strong password hashing, real OTP provider, OTP expiry/retry/abuse limits, short-lived sessions, refresh/revocation, and device/session controls.
- Server-enforced least privilege, patient ownership, branch isolation, clinician/pharmacist scope, consent, and auditable access.
- Short-lived authorized report access; released reports only; verified media storage protection.
- Payment state is backend-authoritative; verify gateway signatures and prevent replay.
- Redact OTPs, passwords, bearer tokens, identifiers, report content, and sensitive payloads from logs/crash analytics.
- Dependency/update review, secure build/release, backup/restore drills, incident response, and security testing.

## Reported findings requiring source verification

The project brief reports insecure password handling, hardcoded OTPs, a default JWT-secret fallback, possible Razorpay webhook signature bypass, insufficient legacy report ownership checks, permanent patient tokens, duplicate patient/appointment identities, inconsistent branch authorization, uncertain local medical-file security, unproven rate-limit coverage, and mobile API modules not registered in the main app. These are unverified reports, but each is a launch blocker until independently verified and regression-tested.

## Required negative tests

- Patient A cannot access Patient B's profile, booking, invoice, report, or media by changing an identifier.
- Branch Director cannot access another branch's patients, staff, billing, or operations.
- Guest cannot read historical reports/records; phone match alone cannot link an account.
- Doctor and pharmacist see only data needed for an authorized workflow.
- Expired/revoked sessions, OTPs, report links, and replayed payment events fail safely.
- Logs and analytics contain no secrets or unnecessary medical data.

## Compliance dependency

Obtain qualified Indian privacy, telemedicine, pharmacy, consumer-protection, and digital-health review before regulated workflows or release. Verify current applicable legislation, rules, professional standards, consent/retention duties, ABDM requirements if pursued, and app-store obligations with counsel; this document is not legal advice or a compliance certification. Never use real patient data in demos or ordinary development tests.
