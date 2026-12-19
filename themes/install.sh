#!/usr/bin/env bash
# Instala los temas de este rice: Colloid (Teal/Green Dark), Tela-nord, Capitaine (+hyprcursor),
# Bibata opcional (--bibata), cursor-rice y wallpapers.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BIBATA=0; [ "${1:-}" = "--bibata" ] && BIBATA=1

sudo pacman -S --needed --noconfirm sassc git rsync inter-font capitaine-cursors \
  hyprcursor kvantum kvantum-qt5 qt5ct qt6ct xdg-user-dirs

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p ~/.themes ~/.local/share/icons ~/.local/bin ~/.config/gtk-4.0

# GTK: Colloid
git clone --depth 1 https://github.com/vinceliuice/Colloid-gtk-theme "$TMP/colloid"
(cd "$TMP/colloid" && ./install.sh -d ~/.themes -t teal green -c dark)
rm -rf ~/.themes/Colloid-*-hdpi ~/.themes/Colloid-*-xhdpi ~/.themes/Colloid-*Compact*
ln -sf ~/.themes/Colloid-Teal-Dark/gtk-4.0/{assets,gtk.css,gtk-dark.css} ~/.config/gtk-4.0/

# Iconos: Tela-nord
git clone --depth 1 https://github.com/vinceliuice/Tela-icon-theme "$TMP/tela"
(cd "$TMP/tela" && ./install.sh -d ~/.local/share/icons nord)
rm -rf ~/.local/share/icons/Tela-nord-light

# Cursores: Capitaine convertido a hyprcursor
mkdir -p "$TMP/cap"
conv() { # $1=tema xcursor  $2=nombre hyprcursor
  hyprcursor-util --extract "/usr/share/icons/$1" -o "$TMP/cap"
  mkdir -p "$TMP/cap/out-$2"
  hyprcursor-util --create "$TMP/cap/extracted_$1" -o "$TMP/cap/out-$2"
  rm -rf ~/.local/share/icons/"$2"; mkdir -p ~/.local/share/icons/"$2"
  cp -r "$TMP/cap/out-$2/theme_Extracted Theme"/* ~/.local/share/icons/"$2"/
  sed -i "s/^name = .*/name = $2/" ~/.local/share/icons/"$2"/manifest.hl
}
conv capitaine-cursors capitaine-hypr
conv capitaine-cursors-light capitaine-hypr-light

# Bibata (opcional)
if [ "$BIBATA" = 1 ]; then
  curl -L https://github.com/ful1e5/Bibata_Cursor/releases/latest/download/Bibata-Modern-Ice.tar.xz | tar -xJ -C ~/.local/share/icons
  curl -L https://github.com/LOSEARDES77/Bibata-Cursor-hyprcursor/releases/download/v1.1/hypr_Bibata-Modern-Ice.tar.gz | tar -xz -C ~/.local/share/icons/Bibata-Modern-Ice
fi

# Wallpapers (la carpeta de Imágenes cambia según el idioma)
WALL="$(xdg-user-dir PICTURES)/wallpapers"
mkdir -p "$WALL"; cp -n "$ROOT"/wallpapers/* "$WALL"/

# Comando para cambiar de cursor
ln -sf "$ROOT/themes/cursor.sh" ~/.local/bin/cursor-rice

gsettings set org.gnome.desktop.interface gtk-theme 'Colloid-Teal-Dark'
gsettings set org.gnome.desktop.interface icon-theme 'Tela-nord-dark'
gsettings set org.gnome.desktop.interface font-name 'Inter 11'
gsettings set org.gnome.desktop.interface accent-color 'teal'
kvantummanager --set KvArcDark || true
"$ROOT/themes/cursor.sh" capitaine || true
echo "Listo. Aplica gtk y qt con: cd $ROOT && stow gtk qt"
