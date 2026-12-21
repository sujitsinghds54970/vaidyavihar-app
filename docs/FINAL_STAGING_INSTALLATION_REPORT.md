# VaidyaVihar Staging Installation Report

## Build

- Branch: `feature/premium-advertising`
- Commit: `ea7728a20c81d9a48eb2f3592dd560e2e108d963`
- Application ID: `com.vaidyavihar.app.staging`
- Version: `1.0.0+1`
- API: `https://vaidyavihar.in`
- APK:
  `build/app/outputs/flutter-apk/vaidyavihar-advertising-contract-20261221-1.0.0.apk`
- Size: 21,336,300 bytes
- SHA-256:
  `0e795b5328495665110313cb0127d18b767f018e510a2fb71bb3c2c1a7fd2e4a`
- APK signature: APK Signature Scheme v2 verified
- Staging certificate SHA-256:
  `b0a15172c7bba22402fe48587a87065e96a90d7315f17c0e3925bead85a03edd`

## Emulator

- Emulator: `emulator-5554`
- Boot state: `1`
- ADB state: `device`
- QEMU emulator: confirmed
- Package installed: `com.vaidyavihar.app.staging`
- Package PID after relaunch: `32756`
- Resumed activity:
  `com.vaidyavihar.app.staging/com.vaidyavihar.app.MainActivity`

The existing staging app was uninstalled before installation, clearing only
its local app data. No physical device or other application was targeted.

## Home and advertising readiness

The synthetic guest session reached the live dashboard. The live advertisement
manifest returned:

- HTTP 200
- Published revision 0
- 0 campaigns
- 0 placements
- `kill_switch: false`

Therefore:

- Home opens correctly.
- Existing clinical service navigation remains available.
- No live banners, campaign cards or opening stories are currently published.
- Story and campaign UI are implemented and contract-ready.
- No advertising content was fabricated or published.

The live dedicated manifest route previously required a matching ETag:
matching ETag behavior returned HTTP 304. Event and attribution requests
cannot succeed until an eligible published campaign exists.

## Reusable reinstall automation

Script:

- [scripts/reinstall_staging_android.sh](../scripts/reinstall_staging_android.sh)
- Workflow documentation:
  [STAGING_REFRESH_WORKFLOW.md](./STAGING_REFRESH_WORKFLOW.md)

Run:

```sh
scripts/reinstall_staging_android.sh
```

Or:

```sh
scripts/reinstall_staging_android.sh emulator-5554
```

The script requires an emulator serial, refuses physical devices, rebuilds,
verifies, uninstalls only the staging package, reinstalls and launches it.

## Screenshot

- [Live staging dashboard](./acceptance_screenshots/20261221-staging-live-home.png)
- SHA-256:
  `96327e93409ac61c8e61bdb343fcf6a1c88e304e5e2b94709ea27e915ebb5674`
