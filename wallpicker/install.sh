#!/usr/bin/env bash
# Descarga el selector de fondos de vladimir2090 (versión fija) y aplica los ajustes de este rice.
# Autor original: https://github.com/vladimir2090/WallpaperPicker-Arch-Matugen
set -euo pipefail

REPO=https://github.com/vladimir2090/WallpaperPicker-Arch-Matugen
VERSION=7de9cf7a1b35b6c20d78d3c91915f7591d33a5c8
DESTINO="$HOME/.config/quickshell/wallpicker-vladimir"
FONDOS="$(xdg-user-dir PICTURES 2>/dev/null || echo "$HOME/Pictures")/wallpapers"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

git init -q "$TMP/repo"
git -C "$TMP/repo" fetch -q --depth 1 "$REPO" "$VERSION"
git -C "$TMP/repo" checkout -q FETCH_HEAD

# Cada cambio debe encontrar su texto original; si no, no se instala nada
python3 - "$TMP/repo/wallpaper-picker/Shell/wallpaper/WallpaperPicker.qml" "$FONDOS" <<'PY'
import json, sys

ruta, fondos = sys.argv[1], sys.argv[2]
texto = open(ruta, encoding="utf-8").read()

def cambiar(viejo, nuevo):
    global texto
    if texto.count(viejo) != 1:
        sys.exit(f"Error: no se encontró una sola vez: {viejo}")
    texto = texto.replace(viejo, nuevo)

cambiar('Quickshell.env("HOME") + "/Image/Wallpapers"', json.dumps(fondos, ensure_ascii=False))
cambiar('/.cache/wallpaper_picker/thumbs', '/.cache/wallpaper_picker_vladimir/thumbs')
cambiar('|| "DP-1" //need to check your monitor', '|| "*" // todas las pantallas')
cambiar('itemWidth: 300', 'itemWidth: 210')
cambiar('itemHeight: 420', 'itemHeight: 294')
cambiar('pgrep -x swww-daemon >/dev/null || swww-daemon &', 'pgrep -x awww-daemon >/dev/null || awww-daemon &')
cambiar('swww img -o ${shellQuote(output)} ', 'awww img -o "$(hyprctl monitors -j | jq -r ".[].name" | paste -sd,)" ')
cambiar('"swww query 2>/dev/null"', '"awww query 2>/dev/null"')
cambiar('notify-send "Обои"', 'notify-send "Fondo"')
# Colores de wallust y recarga de la barra al elegir un fondo
cambiar('            if (useMatugen) {\n',
        '            cmd += `; ${shellQuote(Quickshell.env("HOME") + "/.config/hypr/scripts/Wallustawww.sh")} ${shellQuote(fullPath)}; sleep 2; ${shellQuote(Quickshell.env("HOME") + "/.config/hypr/scripts/Refresh.sh")}`;\n'
        '            if (useMatugen) {\n')

open(ruta, "w", encoding="utf-8").write(texto)
PY

if [ -e "$DESTINO" ] || [ -L "$DESTINO" ]; then
  RESPALDO="$HOME/.respaldo-dotfiles/wallpicker-$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$(dirname "$RESPALDO")"
  mv "$DESTINO" "$RESPALDO"
  echo "Selector anterior respaldado en: $RESPALDO"
fi
mkdir -p "$(dirname "$DESTINO")"
cp -r "$TMP/repo/wallpaper-picker/Shell" "$DESTINO"
echo "Selector de fondos instalado."
