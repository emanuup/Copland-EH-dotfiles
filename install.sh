#!/usr/bin/env bash
# Instalador de Copland-EH-dotfiles (Arch y derivadas, probado en CachyOS).
# Uso: ./install.sh                 instalación completa
#      ./install.sh --solo-enlaces  solo respalda y enlaza las configs con Stow
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
RESPALDO="$HOME/.respaldo-dotfiles/$(date +%Y%m%d-%H%M%S)"

# Paquetes de Stow que son una carpeta completa dentro de ~/.config
CARPETAS=(hypr waybar rofi kitty swaync wlogout wallust cava btop fastfetch)
# Paquetes de Stow que solo aportan archivos sueltos
SUELTOS=(gtk qt zsh)

PAQUETES=(
  # Escritorio
  hyprland hypridle hyprlock hyprsunset hyprpolkitagent
  xdg-desktop-portal-hyprland xdg-desktop-portal-gtk xdg-user-dirs
  waybar rofi swaync wlogout awww wallust quickshell qt6-5compat qt6-svg
  # Terminal
  kitty zsh fzf lsd yazi nano
  # Herramientas que usan los scripts
  cliphist wl-clipboard grim slurp swappy yad jq imagemagick libnotify
  playerctl pamixer brightnessctl pavucontrol wireplumber pipewire-pulse
  network-manager-applet gnome-keyring python-pyquery
  nwg-look
  stow git curl unzip xcur2png python
  # Fuentes
  ttf-jetbrains-mono ttf-jetbrains-mono-nerd ttf-fantasque-nerd
  ttf-fira-code ttf-victor-mono noto-fonts-emoji otf-font-awesome inter-font
)

# Solo se instalan si la persona lo pide
OPCIONALES=(
  btop cava fastfetch qalculate-gtk mpv mpv-mpris yt-dlp thunar blueman nwg-displays
)

paso() { printf '\n\033[1;36m==> %s\033[0m\n' "$1"; }

preguntar() {
  local r
  read -rp "$1 [s/N] " r
  [[ "$r" == [sS] ]]
}

# Mueve al respaldo algo que estorbaría a Stow (si aún no apunta al repo)
respaldar() {
  local ruta="$1"
  [ -e "$ruta" ] || [ -L "$ruta" ] || return 0
  case "$(readlink -f "$ruta")" in "$ROOT"/*) return 0 ;; esac
  local destino="$RESPALDO/${ruta#"$HOME"/}"
  mkdir -p "$(dirname "$destino")"
  mv "$ruta" "$destino"
  echo "Respaldado: $ruta"
}

enlazar() {
  command -v stow >/dev/null || { echo "Falta stow."; exit 1; }
  mkdir -p "$HOME/.config"
  local p f
  for p in "${CARPETAS[@]}"; do respaldar "$HOME/.config/$p"; done
  for p in "${SUELTOS[@]}"; do
    while IFS= read -r -d '' f; do
      respaldar "$HOME/${f#"$ROOT/$p/"}"
    done < <(find "$ROOT/$p" \( -type f -o -type l \) -print0)
  done
  # Quickshell va aparte: la carpeta queda real para que el selector descargado no entre al repo
  mkdir -p "$HOME/.config/quickshell"
  for f in "$ROOT"/quickshell/.config/quickshell/*; do
    respaldar "$HOME/.config/quickshell/$(basename "$f")"
  done
  stow --dir="$ROOT" --target="$HOME" --restow "${CARPETAS[@]}" "${SUELTOS[@]}" quickshell
}

[ "$(id -u)" -ne 0 ] || { echo "No lo ejecutes con sudo ni como root."; exit 1; }

if [ "${1:-}" = "--solo-enlaces" ]; then
  enlazar
  echo "Enlaces creados."
  exit 0
fi

command -v pacman >/dev/null || { echo "Este instalador es para Arch y derivadas."; exit 1; }
AUR="$(command -v paru || command -v yay || true)"
[ -n "$AUR" ] || { echo "Instala paru o yay y vuelve a ejecutar."; exit 1; }

if preguntar "¿Instalar extras (monitor del sistema, visualizador, música, Bluetooth...)?"; then
  PAQUETES+=("${OPCIONALES[@]}")
fi

paso "Instalando paquetes"
"$AUR" -Syu --needed "${PAQUETES[@]}"

xdg-user-dirs-update
paso "Oh My Zsh y sus plugins"
clonar() { [ -d "$2" ] || git clone --depth 1 "$1" "$2"; }
clonar https://github.com/ohmyzsh/ohmyzsh "$HOME/.oh-my-zsh"
PLUGINS="$HOME/.oh-my-zsh/custom/plugins"
clonar https://github.com/zsh-users/zsh-autosuggestions "$PLUGINS/zsh-autosuggestions"
clonar https://github.com/zsh-users/zsh-syntax-highlighting "$PLUGINS/zsh-syntax-highlighting"

# Los temas van antes de Stow: así ~/.config/gtk-4.0 queda como carpeta real
paso "Temas, iconos, cursor y wallpapers"
bash "$ROOT/themes/install.sh"

paso "Enlazando configuraciones"
enlazar

paso "Selector de fondos"
bash "$ROOT/wallpicker/install.sh"

if preguntar "¿Instalar el login animado (SDDM)? Reemplaza /etc/sddm.conf"; then
  bash "$ROOT/sddm/install.sh"
fi

if [ "$(basename "$SHELL")" != "zsh" ] && preguntar "¿Usar zsh como terminal por defecto?"; then
  chsh -s "$(command -v zsh)"
fi

paso "Listo"
[ -d "$RESPALDO" ] && echo "Tu configuración anterior quedó en: $RESPALDO"
echo "Cierra sesión y entra en Hyprland."
