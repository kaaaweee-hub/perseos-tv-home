#!/bin/bash
set -e
cd "$(dirname "$0")"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
source ./device.command
select_device
WORK="$HOME/.perseos-tv-home/devices/$(printf '%s' "$TV" | tr -c 'a-zA-Z0-9._-' '_')"
[ -s "$WORK/home-original.txt" ] || { echo 'No hay componente original registrado. No se modificará Inicio.'; exit 1; }
OLD=$(cat "$WORK/home-original.txt")
[[ "$OLD" =~ ^[a-zA-Z0-9._]+/[a-zA-Z0-9._]+$ ]] && [ "$OLD" != 'org.perseos.tv/.Home' ] || exit 1
adb -s "$TV" shell -n pm enable --user 0 "${OLD%%/*}"
adb -s "$TV" shell -n cmd package set-home-activity --user 0 "$OLD"
ACTUAL=$(adb -s "$TV" shell -n cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tr -d '\r' | tail -1)
[ "$ACTUAL" = "$OLD" ] || { echo 'No se confirmó restauración; PerseOS sigue instalado.'; exit 1; }
adb -s "$TV" shell -n am start -n "$OLD"
echo 'Inicio restaurado. PerseOS permanece instalado y conserva datos.'
