#!/usr/bin/env bash
# Selector de animaciones (basado en el de JaKooLit), para la configuración en Lua

pidof rofi >/dev/null && pkill rofi

carpeta="$HOME/.config/hypr/animations"
destino="$HOME/.config/hypr/UserConfigs/UserAnimations.lua"
tema="$HOME/.config/rofi/config-Animations.rasi"
aviso="$HOME/.config/swaync/images/ja.png"
msg='<b>NOTA</b> › Esto copiará las animaciones en UserAnimations.lua'

elegido=$(find -L "$carpeta" -maxdepth 1 -name '*.lua' -printf '%f\n' | sed 's/\.lua$//' | sort -V |
    rofi -i -dmenu -config "$tema" -mesg "$msg")
[ -n "$elegido" ] || exit 0

cp "$carpeta/$elegido.lua" "$destino"
hyprctl reload
notify-send -u low -i "$aviso" "$elegido" "Animación aplicada"
