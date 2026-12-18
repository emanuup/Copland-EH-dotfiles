#!/usr/bin/env bash
set -e

WALL_DIR="$(xdg-user-dir PICTURES)/wallpapers"
CACHE="$HOME/.cache/wallpaper_picker_vladimir/thumbs"

mkdir -p "$CACHE"

# Crear la miniatura si no existe o regenerarla si el original cambió
# (borrado + renombrado). Se compara el ctime del original con el mtime
# de la miniatura: renombrar un archivo actualiza su ctime pero no su mtime.
for img in "$WALL_DIR"/*.{jpg,jpeg,png,webp}; do
    [ -f "$img" ] || continue

    thumb="$CACHE/$(basename "$img")"

    if [ ! -f "$thumb" ] || [ "$(stat -c %Z "$img")" -gt "$(stat -c %Y "$thumb")" ]; then
        magick "$img" -resize 640x480^ -gravity center -extent 640x480 "$thumb"
    fi
done

# Borrar miniaturas huérfanas (cuyo wallpaper original ya no existe)
for thumb in "$CACHE"/*; do
    [ -f "$thumb" ] || continue
    [ -f "$WALL_DIR/$(basename "$thumb")" ] || rm -f "$thumb"
done
