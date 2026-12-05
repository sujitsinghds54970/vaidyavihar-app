# Phase D: Diagnostic Booking Experience

## Delivered

- Added an in-memory booking cart that survives route changes for the current
  app session, prevents duplicate service IDs, supports removal, and calculates
  item subtotals and totals.
- Added sample branch selection and branch information to scheduling. Only the
  North Collection Centre mock fixture advertises home collection.
- Added sample date/time selection and simulated home address/PIN validation.
  Home serviceability and all displayed slots remain illustrative and are not
  reserved.
- Added an explicit booking review step before creating a local demo record.
- Added a demo confirmation with a persistent disclosure that no real
  appointment was created, plus Home and Activity navigation.
- Extended Activity with upcoming/past grouping for bookings with dates and
  explicit demo status. Rescheduling and cancellation remain unavailable.
- Added English and Hindi localization for the new cart, scheduling, review,
  confirmation, and status copy.
- Added deterministic cart tests and expanded the small-screen widget flow.

## Screen flow

`Explore → Service details → Add to cart / Choose date and time → Cart →
Branch, collection mode, date and sample slot → Review → Demo confirmation →
Activity`

The direct “Choose date and time” action adds the selected service once before
opening scheduling. Adding the same service again does not duplicate it.

## Architecture

- `BookingCartState` and `BookingCartController` hold session-scoped cart and
  scheduling choices in Riverpod. No persistence is used for patient details.
- `diagnosticTestsProvider` and `diagnosticBranchesProvider` remain the source
  for synthetic catalogue and branch data.
- `MockBookingsController` records only demo bookings. Confirmation does not
  call a payment provider, OTP provider, or ERP API.
- Branch/service data is illustrative. The demo home-collection fee is
  `₹100`; it is not an operational quote and must not be used in production.
- The new branch thumbnail reuses project-authored code-drawn artwork; it is
  not a photograph of a real VaidyaVihar site.

## Demo versus live capability

| Capability | Current implementation | Production dependency |
| --- | --- | --- |
| Catalogue and service price | Synthetic local fixtures | Approved, branch-scoped catalogue and pricing API |
| Branch details | Synthetic names and labels | Patient-visible branch API with validated capabilities and hours |
| Home collection | North-branch demo flag; simulated address/PIN | Backend coverage/serviceability check and fee quote |
| Dates and slots | Local sample choices; never reserved | Server availability, cutoff, slot hold, and atomic capacity enforcement |
| Cart and total | Session-only calculation from mock prices | Server-generated quote and expiry; client totals are informational |
| Guest identity | Existing demo preview; OTP is not sent or verified | Rate-limited server OTP challenge and verified booking authorization |
| Patient identity | Existing preview boundary; no identity proof | Secure session, server-derived patient ownership, branch authorization |
| Booking | Local demo record only | Idempotent backend request and confirmed response |
| Payment | Not part of this flow | Approved payment intent, gateway integration, signed webhooks |
| Reschedule/cancel | Not available | Authorized server operations with policy and capacity checks |

## Proposed ERP contract requirements

The API paths are proposals only. No mobile endpoint was verified or called.
Publish and approve OpenAPI schemas before implementing an adapter.

- `GET /api/v1/mobile/branches`: patient-visible branches, supported
  collection modes, operating information, and service capabilities.
- `GET /api/v1/mobile/catalog?branch_id=...`: only currently bookable
  services/packages, typed categories, current prices, preparation metadata
  approved by clinical operations, and report turnaround.
- `GET /api/v1/mobile/availability`: branch, service IDs, collection mode,
  date range, serviceability result, available slots, and hold/expiry rules.
- `POST /api/v1/mobile/quotes`: server-calculated itemized price, fees,
  eligibility, quote ID, and expiry.
- `POST /api/v1/mobile/bookings`: verified identity/challenge, quote ID,
  selected slot and branch, an idempotency key, and server-side atomic checks
  for ownership, authorization, price, booking cutoff, and capacity.
- `GET /api/v1/mobile/bookings/{id}`: return only a booking authorized for the
  authenticated patient; never trust a client-supplied patient ID.

Use stable error codes for invalid input, unauthorized access, unavailable
service/slot, expired quote, conflict, rate limit, and transient errors. Log
correlation IDs, not credentials or medical details.

## Security and privacy

- No real patient records, real addresses, production credentials, or live ERP
  calls were introduced.
- The local demo cart is not proof of identity, authorization, availability,
  or a booking reservation.
- Guests cannot use this flow to access reports or previous patient bookings.
- Never enable live booking until authentication, ownership, branch
  authorization, serviceability, price validation, idempotency, and atomic slot
  capacity have been reviewed in the backend.
- Do not collect GPS coordinates or persist the demo address/PIN.

## Assets and limitations

- No external stock photography was added. The existing original,
  code-drawn artwork remains in use because no commercial image license and
  attribution were verified for an asset during this change.
- Branches, prices, fees, dates, serviceability, and slots are sample values.
- This is a mobile-first demo, not a production booking system.
- Hindi localization has been added for Phase D strings; existing app copy is
  not fully translated.
- There is no backend quote, real slot hold, OTP verification, booking,
  payment, rescheduling, or cancellation integration.

## Verification

- `flutter pub get`: passed; dependencies resolved with no manifest changes.
- `dart format lib test`: passed; no unformatted changes remained.
- `flutter analyze`: passed with no issues.
- `flutter test --no-pub`: passed (2 cart unit tests and 2 widget tests).
- `flutter build apk --debug`: passed in 689.4 seconds. The generated APK is
  `build/app/outputs/flutter-apk/app-debug.apk` (169,092,657 bytes; built
  2026-12-05 19:44 IST). Build output is ignored and not committed.
- `adb devices -l`: no connected Android device was listed; no install or
  device-launch validation was performed.

## Next milestone

Approve a staging mobile API contract and security review, then implement a
typed adapter for server-generated quotes and atomic availability/booking
operations. Keep the demo repositories as the default until that gate passes.
