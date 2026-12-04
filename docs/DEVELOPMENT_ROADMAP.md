# Development Roadmap

## Phase 0 — Discovery and safety

- Resolve workspace/platform discrepancy and install/verify toolchain.
- Review ERP source in a separate, non-production process; verify reported security findings.
- Map identity, booking, branch, report, payment, and storage data flows.
- Agree API/staging owner, clinical/privacy/security/legal reviewers, MVP, languages, device support, and release criteria.
- Complete deeper competitor research from official sources and app-store/live product flows.

**Exit:** factual ERP/schema/API map, prioritized risk register, approved MVP and OpenAPI/staging plan, no production data access.

## Phase 1 — Flutter foundation (after approval)

- Initialize Flutter in the confirmed workspace with approved application ID.
- Set up feature-first architecture, routing, state management, design tokens, localization, mock repositories, analysis and test commands.
- Add only foundation code needed for the first UI milestone.

**Exit:** Android app builds; `flutter analyze` and tests pass; iOS-compatible source; no secrets or real patient data.

## Phase 2 — Patient UI foundation

- Onboarding, login/guest entry, Home, Explore, Activity, Records, Profile shell.
- Add diagnostic browse/booking mock flow and accessible network/error states.

**Exit:** widget/integration tests cover essential navigation, guest restrictions, localization, accessibility states, and low-network failure.

## Phase 3 — Secure ERP integration

- Approve versioned contracts; implement staging auth, OTP, activation, branches, catalogue, availability and booking.
- Add contract, ownership, branch-isolation, idempotency, and abuse-control tests.

**Exit:** security sign-off and negative authorization tests pass; no legacy unsafe endpoints or production data used.

## Phase 4 — Diagnostic completion

- Payments, home collection, released reports/imaging, notifications and verified family access.

**Exit:** backend-authoritative payment reconciliation, short-lived report access, consent/audit evidence, and regression suite.

## Phase 5 — Clinical services

- Credentialed doctor discovery/scheduling, telemedicine, clinical records, e-prescriptions, follow-up.

**Exit:** clinical, legal, privacy, operational, and security approvals; regulated workflows tested.

## Phase 6 — Pharmacy platform

- Licensed own/partner pharmacy integrations, medicine orders, pharmacist review, inventory allocation and delivery.

**Exit:** approved fulfilment model, lawful eligibility, pharmacist and delivery workflows, traceability and support readiness.

## Phase 7 — Advanced care and integrations

- Preventive/chronic care, analytics, interoperability, wearables, partnerships, clinician-supervised AI.

**Exit:** an approved clinical/data governance case and owner for each service; no autonomous diagnosis/prescribing.

## Phase 8 — Release and measured scale

- Android signing/release, security/performance/accessibility/device tests, monitoring, backups and incident response.
- iOS build/signing requires a configured macOS/Xcode environment.

**Exit:** documented release gate, support/incident ownership, measured capacity and recovery objectives. Do not assume the reported VPS can support millions of users.
