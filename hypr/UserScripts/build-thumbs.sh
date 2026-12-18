#!/usr/bin/env bash
# Genera miniaturas para el selector de fondos (solo las que faltan)

WALL_DIR="${WALLPICKER_DIR:-$(xdg-user-dir PICTURES 2>/dev/null || echo "$HOME/Pictures")/wallpapers}"
CACHE="$HOME/.cache/wallpaper_picker/thumbs"

mkdir -p "$CACHE"
shopt -s nullglob nocaseglob

for img in "$WALL_DIR"/*.{jpg,jpeg,png,webp,gif,mp4,mkv,mov,webm}; do
    name=$(basename "$img")
    thumb="$CACHE/$name"
    [ -f "$thumb" ] && continue

    case "${name,,}" in
        # Video: archivo vacío con el mismo nombre; el selector dibuja el recuadro "VIDEO"
        *.mp4|*.mkv|*.mov|*.webm) : > "$thumb" ;;
        # Imagen o GIF: primer cuadro, recortado a 320x320
        *) magick "${img}[0]" -resize 320x320^ -gravity center -extent 320x320 "$thumb" \
             || echo "Falló la miniatura de: $name" >&2 ;;
    esac
done
