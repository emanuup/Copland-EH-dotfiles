#!/usr/bin/env bash
# Abre el selector de fondos (SUPER W). Si ya está abierto, lo cierra.

export WALLPICKER_DIR="$(xdg-user-dir PICTURES 2>/dev/null || echo "$HOME/Pictures")/wallpapers"

pkill -f "quickshell -c wallpicker-vladimir" && exit 0

"$HOME/.config/hypr/UserScripts/build-thumbs-vladimir.sh"
exec hyprctl dispatch exec "[float; center; pin; no_blur on; no_shadow on; border_size 0; size 1800 500] quickshell -c wallpicker-vladimir"
