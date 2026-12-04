# Feature Catalogue

## First functional release boundary (owner-confirmed; mock UI slice implemented)

Patient-facing diagnostic experience: authentication, guest OTP booking, branch discovery, test catalogue, appointments, payments, secure reports, and home sample collection. Build the polished UI against mocks first; real patient data and backend APIs remain blocked until the ERP/security review and staging approval:

- Welcome, language selection, privacy notice, registered patient authentication, secure session UX, and guest OTP booking (mock OTP only in development; never treat it as production verification).
- Branch and diagnostic catalogue discovery, clear availability/pricing, and preparation information.
- Appointment flow with patient/guest distinction, slot selection, confirmation, history/status, reschedule/cancellation entry points.
- Payment initiation/status UI with mock gateway behavior; never present a client-side mock as confirmed production payment.
- Securely released report list/detail/access UX; mock reports only, never show unverified reports or guest historical records.
- Home collection eligibility/address/slot/status flow, only where backend and operational capability are verified.
- Home, Explore, Activity, Records, Profile navigation foundations.
- Loading, error, empty, offline, localization, and accessibility states.

Do not expose historical records to guests. A verified phone number alone must never link a guest to another patient's records. Do not show unreleased reports. This release scope does not waive security, clinical, operational, or compliance gates.

## Full roadmap

| Phase | Feature groups | Acceptance outcome |
|---|---|---|
| 0 — Discovery and safety | Workspace/toolchain, ERP/API inventory, security risk register, compliance review, product decisions | Facts separated from assumptions; no production patient data or unsafe routes used. |
| 1 — Flutter foundation | App shell, feature-first structure, theme, localization, routing, test setup, mock repositories | Clean analysis/test baseline; Android build; iOS-compatible source. |
| 2 — Patient UI foundation | Onboarding, sign-in entry, guest entry, home, Explore, Activity, Records, Profile | Usable responsive UI with accessible loading/error/empty/offline states; no real patient data. |
| 3 — Secure diagnostic integration | Approved auth, activation/OTP, branches/catalogue, availability, booking | Contract tests; ownership and branch-isolation negative tests; safe retries/idempotency. |
| 4 — Diagnostic completion | Payments, home collection, reports/imaging, notifications, family access | Server-verified payment and report authorization; explicit consent; audited access. |
| 5 — Clinical services | Doctor discovery, schedules, telemedicine, records, e-prescriptions, follow-up | Credentialed clinicians, regulated workflows and safety/legal review; no autonomous diagnosis. |
| 6 — Pharmacy | Pharmacy adapters, medicine ordering, pharmacist review, stock allocation, delivery, returns | Licensed entities, lawful eligibility, traceability, professional review, consent and audit. |
| 7 — Advanced care | Preventive/chronic care, analytics, interoperability, clinician-supervised AI, partners | Clinical validation, consent, data governance and operational owners for each service. |
| 8 — Release and scale | Security/performance/device validation, signing, Play release, monitoring and incident response | Release gates passed; capacity is measured, not inferred from a future user target. |

## Backlog with acceptance criteria

1. **Workspace and toolchain:** Install an approved stable Flutter SDK, Dart, Android SDK/platform tools and Java; `flutter doctor -v` has no unresolved Android release blockers.
2. **ERP/API security discovery:** Verify each reported finding in a non-production source review; document owner, evidence, remediation, and regression test. No production patient data is used.
3. **Identity and API contract:** Approve versioned OpenAPI contracts for patient login, guest OTP/booking, branches, catalogue, slots, booking, payments, and report access; define errors, auth, authorization, idempotency, rate limits, and audit requirements.
4. **Foundation app:** App launches on supported Android devices, routes through a shell, has localization/theme tokens, and passes `flutter analyze` and tests.
5. **Mock diagnostic flow:** A user can browse mock branch/tests and complete a guest or registered booking simulation without accessing patient history as a guest.
6. **Secure integration:** Approved staging calls enforce authenticated patient ownership, branch isolation, timeouts, safe error handling, and no sensitive-data logging. Negative authorization tests pass.
7. **Reports/payments:** Released reports are accessed via short-lived server-authorized access; payment confirmation comes only from verified server events and is reconciled.
8. **Clinical/pharmacy expansion:** Each workflow has a named service owner, lawful operational model, consent/audit design, failure handling, and domain-specific tests before UI/API release.

## Future roadmap

Doctor consultation and discovery, telemedicine, e-prescribing, pharmacy/medicine delivery, preventive/chronic care, family record delegation, clinician-supervised AI assistance, ABDM/ABHA, wearables, insurance, and emergency workflows remain in the modular master architecture. They are not part of the first functional release; their data models and APIs must be reviewed before implementation.
