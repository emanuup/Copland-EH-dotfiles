#!/usr/bin/env bash
# Activa o desactiva el touchpad (detecta el nombre en cada equipo)
set -euo pipefail

aviso="$HOME/.config/swaync/images/ja.png"
estado="${XDG_RUNTIME_DIR:-/tmp}/touchpad.status"
nombre="$(hyprctl -j devices | jq -r '[.mice[].name | select(test("touchpad"; "i"))][0] // empty')"

if [ -z "$nombre" ]; then
    notify-send -u low -i "$aviso" "Touchpad" "No se detectó ningún touchpad"
    exit 1
fi

if [ "$(cat "$estado" 2>/dev/null || echo true)" = true ]; then
    nuevo=false; texto="desactivado"
else
    nuevo=true; texto="activado"
fi

hyprctl eval "hl.device({ name = [[$nombre]], enabled = $nuevo })"
echo "$nuevo" >"$estado"
notify-send -u low -i "$aviso" "Touchpad" "$texto"
