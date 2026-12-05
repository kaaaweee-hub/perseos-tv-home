#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}}"
BT="$SDK/build-tools/34.0.0"
JAR="$SDK/platforms/android-28/android.jar"
B="$(mktemp -d)"
trap 'rm -rf "$B"' EXIT
mkdir -p "$B/classes" "$B/dex" dist
"$BT/aapt" package -f -M AndroidManifest.xml -S res -A assets -I "$JAR" -F "$B/base.apk"
javac -encoding UTF-8 -source 8 -target 8 -classpath "$JAR" -d "$B/classes" src/org/perseos/tv/*.java
jar cf "$B/classes.jar" -C "$B/classes" .
"$BT/d8" --min-api 26 --lib "$JAR" --output "$B/dex" "$B/classes.jar"
(cd "$B/dex" && zip -q "$B/base.apk" classes.dex)
"$BT/zipalign" -f 4 "$B/base.apk" "$B/aligned.apk"
if [[ "${PERSEOS_SIGNING_KEY:-}" != "" ]]; then
  : "${PERSEOS_STORE_PASSWORD:?}" "${PERSEOS_KEY_PASSWORD:?}" "${PERSEOS_KEY_ALIAS:?}"
  "$BT/apksigner" sign --ks "$PERSEOS_SIGNING_KEY" --ks-key-alias "$PERSEOS_KEY_ALIAS" --ks-pass env:PERSEOS_STORE_PASSWORD --key-pass env:PERSEOS_KEY_PASSWORD --out dist/PerseOS-TV.apk "$B/aligned.apk"
  "$BT/apksigner" verify --verbose --print-certs dist/PerseOS-TV.apk
else
  cp "$B/aligned.apk" dist/PerseOS-TV-unsigned.apk
  echo 'APK sin firma: no instalable. Configura una clave de distribución persistente.'
fi
