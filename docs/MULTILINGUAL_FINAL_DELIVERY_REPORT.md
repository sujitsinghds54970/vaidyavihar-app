# VaidyaVihar Multilingual Final Delivery Report

## Latest commit

- Commit: `1b9431ff1ae362a5329f1c46e89e3e3ab58fb5d`
- Branch: `feature/premium-advertising`
- Feature branch is pushed to `origin`.

## APK

- Package: `com.vaidyavihar.app.staging`
- Version: `1.0.0+1`
- APK:
  `build/app/outputs/flutter-apk/vaidyavihar-multilingual-staging-1.0.0.apk`
- Size: 21,336,328 bytes
- SHA-256:
  `b2205c06055d75b4f226ca57cf582227fa0a6dca8cea0d97d038e1e304155eb1`
- Staging certificate SHA-256:
  `b0a15172c7bba22402fe48587a87065e75a0d73ae0d8a6d31c2d20e5f0f1d2`
- APK Signature Scheme v2: verified

The staging key is stored outside the repository. No key or password is embedded.

## Android emulator

- Emulator: `emulator-5554`
- Booted: yes
- Package running: `com.vaidyavihar.app.staging`
- Resumed PID at final check: `2575`
- Top resumed activity:
  `com.vaidyavihar.app.staging/com.vaidyavihar.app.MainActivity`

The existing staging package was uninstalled and only that package was
reinstalled. No physical Android device or other package was targeted.

## Localization implementation

Implemented:

- Central 25-language registry
- First-launch language selection
- Searchable language list
- Device-language suggestion
- Persistent selected locale
- Profile language selection
- Welcome-screen language entry
- Available/planned/in-progress labels
- English and Hindi production resource parity
- RTL metadata for Urdu, Kashmiri and Sindhi
- Upgrade-safe onboarding preference
- State-preserving application-wide locale switching

Production-ready:

- English
- Hindi

In progress:

- Hinglish

Planned/unavailable:

- Bhojpuri
- Maithili
- Bengali
- Marathi
- Tamil
- Telugu
- Gujarati
- Kannada
- Malayalam
- Odia
- Punjabi
- Urdu
- Assamese
- Bodo
- Dogri
- Kashmiri
- Konkani
- Manipuri
- Nepali
- Sanskrit
- Santali
- Sindhi

These planned locales are selectable only in the registry for future design;
they are disabled in the live language chooser and are not claimed as
translation-complete.

## Verification

- English ARB keys: 688
- Hindi ARB keys: 688
- Missing English/Hindi keys: 0
- Localization registry tests: passed
- Advertising contract fixtures: 7 passed
- Full suite: 128 passed, 10 skipped
- Staging APK build: passed
- APK signature: passed
- Emulator install: passed
- Emulator launch: passed
- First-launch language screen: verified
- English/Hindi/Planned labels: verified

## Screenshot

- [Multilingual first-launch screenshot](./acceptance_screenshots/20261221-multilingual-launch.png)
- [Staging live Home screenshot](./acceptance_screenshots/20261221-staging-live-home.png)

## Remaining limitations

- Hinglish resource translation is not complete.
- Regional language packs require reviewed translations.
- Medical, consent and preparation translations require qualified human review.
- ERP dynamic localization endpoints are not approved for implementation.
- Urdu and other RTL locales require real RTL UI validation beyond metadata.
- Voice/read-aloud features remain future scope.
- Advertising screens remain contract-ready but the live API currently has
  revision 0 and no published campaigns.

## Reinstall

```sh
scripts/reinstall_staging_android.sh
```

Or select a specific emulator:

```sh
scripts/reinstall_staging_android.sh emulator-5554
```
