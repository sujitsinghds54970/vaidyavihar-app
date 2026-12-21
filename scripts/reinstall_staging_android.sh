#!/bin/sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$repo_root"

serial=${1:-}
if [ -n "$serial" ]; then
    if ! adb -s "$serial" get-state >/dev/null 2>&1; then
        echo "The requested Android device is unavailable: $serial" >&2
        exit 2
    fi
else
    serial=$(
        adb devices -l |
        awk '
            $1 != "List" && $2 == "device" {
                if ($0 ~ /emulator-/) {
                    print $1
                    exit
                }
            }
        '
    )
fi

if [ -z "$serial" ]; then
    echo "No running Android emulator was found." >&2
    exit 2
fi

case "$serial" in
    emulator-* ) ;;
    * )
        echo "Refusing to operate on a physical device: $serial" >&2
        exit 2
        ;;
esac

if [ "$(adb -s "$serial" shell getprop ro.boot.qemu 2>/dev/null | tr -d '\r')" != "1" ]; then
    echo "Refusing to operate on a non-emulator device: $serial" >&2
    exit 2
fi

package=com.vaidyavihar.app.staging
key_dir=/Users/sujitsingh/.copilot/session-state/c972ca83-296b-42c7-9ead-dfabe23ccb93/files/vaidyavihar-staging-signing
keystore="$key_dir/vaidyavihar-staging.jks"

if [ ! -r "$key_dir/store-password.txt" ] ||
   [ ! -r "$key_dir/key-password.txt" ] ||
   [ ! -r "$keystore" ]; then
    echo "Staging signing material is unavailable outside the workspace." >&2
    exit 2
fi

echo "Selected emulator: $serial"
flutter pub get

export VV_STAGING_API_BASE_URL='https://vaidyavihar.in'
export VV_STAGING_KEYSTORE_FILE="$keystore"
export VV_STAGING_KEY_ALIAS='vaidyavihar-staging'
export VV_STAGING_STORE_PASSWORD=$(cat "$key_dir/store-password.txt")
export VV_STAGING_KEY_PASSWORD=$(cat "$key_dir/key-password.txt")
export VV_REPORTS_API_CONTRACT='approved_v1'
export VV_FINANCIAL_HISTORY_API_CONTRACT='approved_v1'

"$repo_root/tool/build_staging_android.sh"

apk="$repo_root/build/app/outputs/flutter-apk/app-release.apk"
if [ ! -f "$apk" ]; then
    echo "Staging APK was not generated." >&2
    exit 1
fi

BT="/Users/sujitsingh/Library/Android/sdk/build-tools/36.0.0"
if [ -x "$BT/apksigner" ]; then
    "$BT/apksigner" verify --verbose --print-certs "$apk"
else
    echo "Android apksigner tool is unavailable." >&2
    exit 1
fi

if adb -s "$serial" shell pm list packages | grep -q "package:$package"; then
    adb -s "$serial" uninstall "$package"
fi

adb -s "$serial" install -r "$apk"
adb -s "$serial" shell monkey -p "$package" -c android.intent.category.LAUNCHER 1

echo "Installed package: $package"
echo "Emulator: $serial"
echo "APK: $apk"
shasum -a 256 "$apk"
