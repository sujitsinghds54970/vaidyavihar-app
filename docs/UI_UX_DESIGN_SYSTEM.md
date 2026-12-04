# UI/UX Design System — Proposal

## Product direction

Patient-first, calm, trustworthy, accessible, fast on affordable Android devices and variable networks. Do not copy competitor layouts or assets. No final brand colors, logo, or typography assets were provided; begin with configurable tokens and replace them only after brand approval.

## Navigation and hierarchy

Persistent primary navigation: **Home · Explore · Activity · Records · Profile**. Contextual service hubs and universal search organize diagnostics, doctors, medicines, and home care without adding many bottom tabs.

```text
Home
  Search / book test / upcoming appointment / report status / support
Explore
  Branches / diagnostics / doctors / medicines / home care (enabled services only)
Activity
  Upcoming, past, cancelled bookings and orders
Records
  Released reports and authorized health history
Profile
  Identity, language, privacy/consent, family access, preferences, support
```

Onboarding and authentication should distinguish registered patient login from guest booking. Guest mode must not expose historical records.

## Design tokens and components

- Semantic color tokens (primary, surface, background, success, warning, error, focus) to be set after brand review; ensure contrast and avoid color-only status cues.
- Typography scale with readable body text, scalable text, Devanagari coverage, and explicit line-height.
- Consistent spacing/radius/elevation tokens; responsive layouts and touch targets.
- Reusable cards, buttons, form fields, search, appointment/status panels, dialogs, and consent summaries.
- First-class loading, skeleton, empty, validation, retryable/non-retryable error, offline, and stale-data states.
- Dark-mode readiness; reduced-motion-aware animation; screen-reader labels and logical focus order.

## Localization and accessibility

Set up Flutter localization infrastructure for Hindi and English, locale-aware dates/numbers, and translation review by fluent speakers. Support text scaling, semantic labels, keyboard/switch access where applicable, contrast, and accessible charts/report status. Do not translate medical advice without qualified review.

## Research snapshot (official public product pages; not hands-on UX testing)

| Reference | Publicly described capabilities | Design takeaway (not a copying instruction) |
|---|---|---|
| Apollo 24\|7 | Online consultation, pharmacy, home diagnostics, digital health vault ([source](https://www.apollo247.com/)) | Make service entry points discoverable while retaining a focused diagnostics journey. |
| Tata 1mg | Pharmacy, home sample collection/diagnostics, doctor consultations ([source](https://www.1mg.com/aboutUs?navBarVisibility=false)) | Clear service categories and operational availability are important. |
| Practo | Doctor discovery/appointments, video consultation, lab tests, digital prescriptions ([source](https://www.practo.com/)) | Separate discovery, appointment status, and clinical follow-up clearly. |
| Labcorp / MyLabcorp | Results, health trends, appointments, bills; AI result assistance described ([source](https://www.labcorp.com/patients/mylabcorp)) | Reports should support longitudinal context, but explanations must be cautious and clinician-aware. |
| MyChart | Appointments, results, medication, records, family and cross-organization access ([source](https://www.mychart.org/l/en-us/explore/)) | Treat records, sharing, and caregiver access as permissioned workflows. |
| NHS App | Appointments, prescriptions, medical record and health information ([source](https://digital.nhs.uk/services/nhs-app/nhs-app-features)) | Put common patient tasks and trusted information within predictable navigation. |

This is a limited initial desk scan of official public pages, not the complete competitor feature matrix requested for later discovery. Feature availability varies by region, account, and service; verify live app flows and current policies before product decisions.
