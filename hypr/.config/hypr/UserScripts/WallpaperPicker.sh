#!/usr/bin/env bash
# Abre el selector de fondos (SUPER W). Si ya está abierto, lo cierra.

export WALLPICKER_DIR="$(xdg-user-dir PICTURES 2>/dev/null || echo "$HOME/Pictures")/wallpapers"

pkill -f "quickshell -c wallpicker-vladimir" && exit 0

"$HOME/.config/hypr/UserScripts/build-thumbs-vladimir.sh"
exec hyprctl dispatch 'hl.dsp.exec_cmd("quickshell -c wallpicker-vladimir", { float = true, center = true, pin = true, no_blur = true, no_shadow = true, border_size = 0, size = { 1800, 500 } })'
