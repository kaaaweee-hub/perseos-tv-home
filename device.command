#!/bin/bash
select_device(){
 command -v adb >/dev/null || brew install android-platform-tools || return 1
 adb start-server >/dev/null
 adb mdns services || true
 adb devices -l
 if [ -z "${TV:-}" ]; then
  read -r -p 'Serial ADB conectado o IP:puerto (IP sola usa 5555): ' TV </dev/tty
 fi
 [ -n "$TV" ] || return 1
 if [[ "$TV" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then TV="$TV:5555"; fi
 if [[ "$TV" == *:* ]]; then adb connect "$TV"; fi
 [ "$(adb -s "$TV" get-state 2>/dev/null)" = device ] || { echo 'ADB no autorizado. Revisa la TV; si usa emparejamiento, ejecuta adb pair primero.'; return 1; }
 local api model maker
 api=$(adb -s "$TV" shell -n getprop ro.build.version.sdk | tr -d '\r')
 maker=$(adb -s "$TV" shell -n getprop ro.product.manufacturer | tr -d '\r')
 model=$(adb -s "$TV" shell -n getprop ro.product.model | tr -d '\r')
 [[ "$api" =~ ^[0-9]+$ ]] && [ "$api" -ge 26 ] || { echo 'Requiere API 26 o superior'; return 1; }
 printf 'Dispositivo: %s %s · API %s\n' "$maker" "$model" "$api"
 adb -s "$TV" shell -n wm size; adb -s "$TV" shell -n wm density
 if ! adb -s "$TV" shell -n pm list features | grep -Eq 'android.software.leanback|android.hardware.type.television'; then
  echo 'No se identificó como Android TV; no se instalará.'; return 1
 fi
}
