# Database and ERP Data Integration

## Constraints

- The Flutter application must never connect directly to PostgreSQL.
- Database names, schema, constraints, and deployed data have not been independently inspected.
- The project brief reports duplicate patient and appointment identity models. Do not merge or migrate them without source/schema evidence and an approved rollback plan.

## Initial schema map to verify

Reported entities: Branch, User, Patient, PatientProfile, BranchTest, TestBooking, Appointment, PatientAppointment, Invoice, Payment, DailyEntry, LIS results, diagnostic reports, and diagnostic images.

For each entity, record source tables/models, primary/foreign keys, lifecycle/state transitions, branch ownership, PHI classification, retention, writers, consumers, and API exposure. Verify which patient and appointment models are authoritative.

## Canonical identity proposal

Before any account linking, define stable patient identity, duplicate resolution, source-of-truth rules, matching evidence, human review path, conflict handling, audit trail, and rollback. A matching mobile number alone is not sufficient proof to expose a medical record. Guest booking must remain isolated until a secure, explicit activation/linking process is verified.

## Future domain candidates (not approved schema)

Clinical encounters, clinician credentials, teleconsultation sessions, electronic prescriptions/items, pharmacy locations/licences, medicine catalogue, inventory batches/reservations, orders, dispensing events, delivery assignments, care plans, consent records, and audit events require backend design review.

## Migration review gates

1. Schema and data profiling in a protected non-production environment using synthetic or properly de-identified data.
2. Impact analysis for existing ERP consumers and branch workflows.
3. Backward compatibility, dual-read/write requirements if any, data reconciliation and migration observability.
4. Tested backup, restore, rollback, and staged deployment.
5. Approval from ERP/data owner, security, and clinical/privacy stakeholders.

No schema or migration changes are proposed in this milestone.
