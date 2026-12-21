# Staging Android Refresh Workflow

## Full rebuild and reinstall

From the Flutter workspace:

```sh
scripts/reinstall_staging_android.sh
```

The script accepts an emulator serial as an optional argument:

```sh
scripts/reinstall_staging_android.sh emulator-5554
```

It:

1. Requires an emulator serial and rejects physical devices.
2. Runs dependency resolution and static analysis.
3. Builds the Oracle staging APK using the staging-only key outside source.
4. Verifies APK signature.
5. Uninstalls only `com.vaidyavihar.app.staging`.
6. Installs the new APK and launches it.

## Faster refresh without rebuilding

When only local app configuration or login state should be cleared:

```sh
adb -s emulator-5554 uninstall com.vaidyavihar.app.staging
adb -s emulator-5554 install -r build/app/outputs/flutter-apk/app-release.apk
adb -s emulator-5554 shell monkey -p com.vaidyavihar.app.staging -c android.intent.category.LAUNCHER 1
```

This workflow is valid only after the existing APK has already been verified
and is not stale. It does not clear another application's data.
