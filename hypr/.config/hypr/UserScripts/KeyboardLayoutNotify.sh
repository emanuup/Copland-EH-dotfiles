#!/usr/bin/env bash
# Avisa con swaync cada vez que cambia la distribución del teclado
sock="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"
socat -U - "UNIX-CONNECT:$sock" | while read -r line; do
  case "$line" in
    activelayout\>\>*)
      layout="${line#activelayout>>*,}"
      notify-send -u low -t 1500 "Teclado" "Distribución: $layout"
      ;;
  esac
done
