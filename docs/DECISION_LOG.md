# Decision Log

| ID | Status | Decision / proposal | Rationale and evidence | Revisit when |
|---|---|---|---|---|
| D-001 | Proposed | Flutter mobile client; Android-first, maintain iOS-compatible source. | Product brief; iOS signing/build needs configured macOS/Xcode. | Platform priorities change. |
| D-002 | Proposed | Mobile app accesses backend only through versioned HTTPS APIs; proposed namespace `/api/v1/mobile`. | Security boundary; ERP routes/contracts not verified. | ERP API review approves exact namespace. |
| D-003 | Proposed | Mock repositories before production integration. | Prevents unsafe legacy API use while ERP risks are verified. | Staging contracts pass security review. |
| D-004 | Proposed | Feature-first modular structure with presentation/application/domain/data separation where useful. | Supports testability without prebuilding every future module. | Initial implementation reveals concrete need. |
| D-005 | Approved | Riverpod; Bloc remains an alternative if explicit event/state transitions become a team requirement. | Owner selected Riverpod. Verify compatibility against installed Flutter/Dart before adding. | Revisit if team workflow or SDK compatibility requires it. |
| D-006 | Proposed | `go_router` for declarative navigation/deep links. | Flutter architecture guidance recommends it for most apps; route guards still must not replace backend authorization. | Concrete routing limitations arise. |
| D-007 | Proposed | No final brand colors until approved assets/brand guidance are supplied. | Avoid inventing brand identity; use semantic configurable tokens. | Brand assets arrive. |
| D-008 | Approved | Use `com.vaidyavihar.app` as application ID. | Owner selected this identifier; verify publisher ownership/availability before store release. | Before publication. |
| D-009 | Confirmed | Use `/Users/sujitsingh/Desktop/vaidyavihar-app` on the current Mac. | Owner confirmed current Mac workspace despite the brief's Windows reference. | If development machine changes. |
| D-010 | Adjusted after verification | Android minimum API 24 (Android 7.0) for Flutter 3.50.1. | The owner's API 23 choice was provisional. Flutter 3.50.1 declares a default minimum Android SDK of 24; API 23 would be unsupported. Re-evaluate on Flutter/plugin upgrades. | Toolchain/package selection or product requirement change. |
| D-011 | Approved | First functional release includes registered authentication, guest OTP booking, branch/test discovery, appointments, payments, secure reports, and home collection. | Owner selected scope. Build UI with mock data first; real integration requires backend authorization, operational readiness, security remediation, and approved staging contracts. | MVP acceptance review. |
| D-012 | Confirmed | Future modular roadmap includes doctor consultation, telemedicine, e-prescriptions, pharmacy, medicine delivery, preventive care, and AI assistance. | Owner explicitly retained these in the master product architecture; implementation remains subject to clinical, legal, security, and service readiness. | Feature-specific discovery gates. |
