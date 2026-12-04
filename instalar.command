#!/bin/bash
set -e
umask 077
cd "$(dirname "$0")"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
source ./device.command
select_device
PKG=org.perseos.tv
WORK="$HOME/.perseos-tv-home"
mkdir -p "$WORK"
umask 077
command -v adb >/dev/null || brew install android-platform-tools
DEVICE_DIR="$WORK/devices/$(printf '%s' "$TV" | tr -c 'a-zA-Z0-9._-' '_')"
mkdir -p "$DEVICE_DIR"
CURRENT=$(adb -s "$TV" shell -n cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tr -d '\r' | tail -1)
if [ ! -s "$DEVICE_DIR/home-original.txt" ]; then
 if [ "$CURRENT" = "org.perseos.tv/.Home" ]; then
  echo 'PerseOS ya es Inicio. Indica el componente anterior (paquete/actividad), o deja vacío para omitir restauración:'
  read -r CURRENT </dev/tty
 fi
 if [[ "$CURRENT" =~ ^[a-zA-Z0-9._]+/[a-zA-Z0-9._]+$ ]] && [ "$CURRENT" != 'org.perseos.tv/.Home' ]; then
  printf '%s\n' "$CURRENT" > "$DEVICE_DIR/home-original.txt"
 fi
fi
adb -s "$TV" shell -n getprop > "$DEVICE_DIR/device-properties.txt"
adb -s "$TV" shell -n pm list packages -d > "$DEVICE_DIR/disabled.txt"
if ! /usr/libexec/java_home -v 17 >/dev/null 2>&1; then
 brew install --cask temurin@17
fi
export JAVA_HOME=$(/usr/libexec/java_home -v 17)
export PATH="$JAVA_HOME/bin:$PATH"
SDK="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
mkdir -p "$SDK"
SM="$SDK/cmdline-tools/latest/bin/sdkmanager"
if [ ! -x "$SM" ]; then
 if command -v sdkmanager >/dev/null; then SM=$(command -v sdkmanager); else
 brew install --cask android-commandlinetools
 SM=$(command -v sdkmanager || true)
 [ -n "$SM" ] || SM="$(brew --prefix)/share/android-commandlinetools/cmdline-tools/latest/bin/sdkmanager"
 fi
fi
[ -x "$SM" ] || { echo 'No se encontro sdkmanager'; exit 1; }
echo 'Android SDK puede pedir aceptar sus licencias. Revisa y responde y si estas de acuerdo.'
if [ ! -f "$SDK/platforms/android-28/android.jar" ] || [ ! -x "$SDK/build-tools/34.0.0/d8" ]; then
 "$SM" --sdk_root="$SDK" --licenses </dev/tty
 "$SM" --sdk_root="$SDK" 'platforms;android-28' 'build-tools;34.0.0'
fi
BT="$SDK/build-tools/34.0.0"; JAR="$SDK/platforms/android-28/android.jar"
B=$(mktemp -d "$WORK/build.XXXXXX")
mkdir -p "$B/classes" "$B/dex"
"$BT/aapt" package -f -M AndroidManifest.xml -S res -A assets -I "$JAR" -F "$B/base.apk"
javac -source 8 -target 8 -classpath "$JAR" -d "$B/classes" src/org/perseos/tv/Home.java
jar cf "$B/classes.jar" -C "$B/classes" .
"$BT/d8" --min-api 26 --lib "$JAR" --output "$B/dex" "$B/classes.jar"
(cd "$B/dex" && zip -q "$B/base.apk" classes.dex)
"$BT/zipalign" -f 4 "$B/base.apk" "$B/aligned.apk"
if [ ! -f "$WORK/signing.jks" ]; then
 keytool -genkeypair -keystore "$WORK/signing.jks" -storepass perseos-local -keypass perseos-local -alias perseos -keyalg RSA -keysize 2048 -validity 10000 -dname 'CN=PerseOS Local TV' -storetype JKS
fi
if [ -f "$WORK/PerseOS-TV.apk" ]; then cp "$WORK/PerseOS-TV.apk" "$DEVICE_DIR/previous-local-$(date +%Y%m%d-%H%M%S).apk"; fi
"$BT/apksigner" sign --ks "$WORK/signing.jks" --ks-pass pass:perseos-local --key-pass pass:perseos-local --out "$WORK/PerseOS-TV.apk" "$B/aligned.apk"
"$BT/apksigner" verify "$WORK/PerseOS-TV.apk"
cp "$WORK/PerseOS-TV.apk" "$DEVICE_DIR/candidate.apk"
adb -s "$TV" install -r "$WORK/PerseOS-TV.apk"
adb -s "$TV" shell -n am start -W -n "$PKG/.Home"
echo 'Comprueba el nuevo launcher en la TV. El anterior sigue instalado.'
read -r -p 'Establecer PerseOS como Inicio predeterminado? [s/N] ' R </dev/tty
case "$R" in s|S)
 adb -s "$TV" shell -n cmd package set-home-activity --user 0 "$PKG/.Home" || true
 adb -s "$TV" shell -n cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME
 echo 'Si no aparece org.perseos.tv/.Home, selecciona PerseOS al pulsar Inicio si el firmware lo permite.';;
 *) echo 'Modo prueba: no se cambia Inicio.';; esac
echo "APK y respaldos: $WORK; dispositivo: $DEVICE_DIR"
