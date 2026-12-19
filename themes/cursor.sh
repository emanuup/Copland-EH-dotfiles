#!/usr/bin/env bash
# Cambia el cursor en Hyprland, GTK y XWayland. Uso: cursor.sh capitaine|capitaine-white|bibata
set -euo pipefail
case "${1:-}" in
  capitaine)       X=capitaine-cursors;       H=capitaine-hypr ;;
  capitaine-white) X=capitaine-cursors-light; H=capitaine-hypr-light ;;
  bibata)          X=Bibata-Modern-Ice;       H=Bibata-Modern-Ice ;;
  *) echo "Uso: $0 capitaine|capitaine-white|bibata"; exit 1 ;;
esac
ENV="$HOME/.config/hypr/configs/ENVariables.lua"
sed -i "s|hl.env(\"HYPRCURSOR_THEME\", \".*\")|hl.env(\"HYPRCURSOR_THEME\", \"$H\")|; s|hl.env(\"XCURSOR_THEME\", \".*\")|hl.env(\"XCURSOR_THEME\", \"$X\")|" "$ENV"
gsettings set org.gnome.desktop.interface cursor-theme "$X"
[ -f ~/.icons/default/index.theme ] && sed -i "s|^Inherits=.*|Inherits=$X|" ~/.icons/default/index.theme
hyprctl setcursor "$H" 28
echo "Cursor: $X. Cierra sesión para que lo tomen las apps ya abiertas."
