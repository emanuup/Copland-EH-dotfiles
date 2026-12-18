#!/usr/bin/env bash
# Instala SDDM con temas animados de qylock (Darkkal44) y tema aleatorio en cada arranque
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
THEMES=(pixel-night-city pixel-rainyroom pixel-skyscrapers pixel-sakura)

sudo pacman -S --needed --noconfirm sddm qt6-5compat qt6-multimedia \
  qt6-multimedia-ffmpeg qt6-svg qt6-declarative

TMP="$(mktemp -d)"
git clone --depth 1 --filter=blob:none --sparse https://github.com/Darkkal44/qylock "$TMP/qylock"
git -C "$TMP/qylock" sparse-checkout set themes
for t in "${THEMES[@]}"; do
  src="$(find "$TMP/qylock" -type d -name "$t" | head -1)"
  if [ -n "$src" ]; then
    sudo rm -rf "/usr/share/sddm/themes/$t"
    sudo cp -r "$src" /usr/share/sddm/themes/
  else
    echo "Aviso: no se encontró el tema $t en qylock"
  fi
done
rm -rf "$TMP"

sudo install -m755 "$DIR/usr/local/bin/sddm-random-theme" /usr/local/bin/sddm-random-theme
sudo install -Dm644 "$DIR/etc/systemd/system/sddm.service.d/random-theme.conf" \
  /etc/systemd/system/sddm.service.d/random-theme.conf
[ -f /etc/sddm.conf ] && sudo cp /etc/sddm.conf /etc/sddm.conf.respaldo
sudo install -m644 "$DIR/etc/sddm.conf" /etc/sddm.conf

sudo systemctl daemon-reload
sudo systemctl enable sddm
echo "Listo. Reinicia para ver el login."
