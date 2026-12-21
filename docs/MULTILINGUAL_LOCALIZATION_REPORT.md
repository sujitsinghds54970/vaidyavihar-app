# VaidyaVihar Multilingual Localization Report

## Delivery status

The first-launch language experience and profile language architecture are
implemented. English and Hindi are the only production-ready locale
experiences. Hinglish is marked in progress. Bhojpuri and Maithili are marked
planned. The remaining 20 target languages are registered and unavailable until
reviewed resources exist.

## Registry

The centralized registry covers 25 initial languages:

| Status | Languages |
| --- | --- |
| Production ready | English, Hindi |
| In progress | Hinglish |
| Planned | Bhojpuri, Maithili, Bengali, Marathi, Tamil, Telugu, Gujarati, Kannada, Malayalam, Odia, Punjabi, Urdu, Assamese, Bodo, Dogri, Kashmiri, Konkani, Manipuri, Nepali, Sanskrit, Santali, Sindhi |

Urdu, Kashmiri and Sindhi are registered with RTL metadata.

## Implemented architecture

- Persistent locale selection with secure storage
- Reactive application-wide locale controller
- First-launch language-selection experience
- Welcome/login language switch entry
- Profile language selection
- Device language suggestion
- 25-language registry
- Explicit unavailable/planned labels
- English/Hindi resource parity
- RTL capability metadata
- Existing ARB localization delegates retained
- Upgrade-safe onboarding flag

## Verification

- English ARB keys: 688
- Hindi ARB keys: 688
- Missing English/Hindi keys: 0
- Localization registry tests: passed
- Advertising and locale-related focused tests: passed
- Full suite: 128 passed, 10 skipped

## Staging APK

- APK: `build/app/outputs/flutter-apk/vaidyavihar-multilingual-staging-1.0.0.apk`
- Package: `com.vaidyavihar.app.staging`
- Version: `1.0.0+1`
- Size: 21,336,328 bytes
- SHA-256: `b2205c06055d75b4f226ca57cf582227fa0a6dca8cea0d97d038e1e304155eb1`
- Signature: staging APK signature scheme v2 verified

## Android evidence

The fresh staging APK was installed on `emulator-5554` and launched in
first-launch language selection. The UI showed English and Hindi as Available
and Bhojpuri/Maithili/Bengali and later locales as Planned.

Screenshot:

- [20261221-multilingual-launch.png](./acceptance_screenshots/20261221-multilingual-launch.png)

## Remaining limitations

- Hinglish resource generation is not complete.
- Regional language packs require reviewed translations.
- Medical, consent and preparation translations require qualified review.
- ERP dynamic localization endpoints were not approved for implementation.
- Urdu and Kashmiri/Sindhi need real RTL UI validation beyond metadata.
- Voice search/read-aloud remains future scope.
- Incomplete locales must remain unavailable, not marked production-ready.
