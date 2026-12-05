#!/usr/bin/env bash
set -euo pipefail
TV="${1:-192.168.1.147:5555}"
PKG=org.perseos.tv
OUT="${2:-$HOME/Downloads/PerseOS-memoria-$(date +%Y%m%d-%H%M%S).txt}"
adb -s "$TV" get-state >/dev/null
{
echo "=== FECHA ==="
date
echo "=== VERSION ==="
adb -s "$TV" shell -n dumpsys package "$PKG" | grep -E 'versionName=|versionCode='
echo "=== PANTALLA ==="
adb -s "$TV" shell -n wm size
adb -s "$TV" shell -n wm density
echo "=== REINICIO DEL PROCESO (sin borrar datos) ==="
adb -s "$TV" shell -n am force-stop "$PKG"
adb -s "$TV" shell -n am start -W -n "$PKG/.Home"
for delay in 5 15 30 60; do
  sleep "$delay"
  echo "=== MUESTRA $(date +%H:%M:%S), pausa ${delay}s ==="
  adb -s "$TV" shell -n dumpsys meminfo "$PKG"
  adb -s "$TV" shell -n cat /proc/meminfo | grep -E '^MemTotal:|^MemAvailable:'
done
echo "=== CRASHES (historial disponible) ==="
adb -s "$TV" logcat -b crash -d -t 100 </dev/null
} | tee "$OUT"
echo "Informe guardado: $OUT"
