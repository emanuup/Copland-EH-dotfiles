<div align="center">

# Copland-EH-dotfiles

<p>
  <strong>A Hyprland rice for Arch-based distros — configured in Lua, localized in Spanish, with dynamic wallpaper-driven colors.</strong>
</p>

<p>
  <a href="README.md"><img src="https://img.shields.io/badge/Lang-English-5e9ca0?style=flat-square&labelColor=1b1918" alt="English"></a>
  <a href="README.es.md"><img src="https://img.shields.io/badge/Idioma-Espa%C3%B1ol-c48a5a?style=flat-square&labelColor=1b1918" alt="Español"></a>
</p>

<p>
  <img src="https://img.shields.io/badge/OS-Arch%20%2F%20CachyOS-7ea6c2?style=for-the-badge&logo=archlinux&logoColor=white&labelColor=1b1918" alt="Arch / CachyOS">
  <img src="https://img.shields.io/badge/WM-Hyprland-5e9ca0?style=for-the-badge&logo=hyprland&logoColor=white&labelColor=1b1918" alt="Hyprland">
  <img src="https://img.shields.io/badge/Config-Lua-7ea6c2?style=for-the-badge&logo=lua&logoColor=white&labelColor=1b1918" alt="Lua">
  <a href="https://github.com/emanuup/Copland-EH-dotfiles/stargazers"><img src="https://img.shields.io/github/stars/emanuup/Copland-EH-dotfiles?style=for-the-badge&logo=github&color=c48a5a&labelColor=1b1918" alt="GitHub Stars"></a>
  <a href="https://github.com/emanuup/Copland-EH-dotfiles/commits/main"><img src="https://img.shields.io/github/last-commit/emanuup/Copland-EH-dotfiles?style=for-the-badge&logo=git&color=d48c9c&labelColor=1b1918" alt="Last Commit"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/emanuup/Copland-EH-dotfiles?style=for-the-badge&color=8fa876&labelColor=1b1918" alt="License"></a>
</p>

<p>
  <a href="#-showcase">Showcase</a> ·
  <a href="#-details">Details</a> ·
  <a href="#-installation">Installation</a> ·
  <a href="#-customization">Customization</a> ·
  <a href="#-keybinds">Keybinds</a> ·
  <a href="#-credits">Credits</a>
</p>

<br>

<img src="docs/capturas/escritorio.png" alt="Copland-EH Hyprland Desktop" width="100%">

</div>

---

## ✨ Highlights

- **Dynamic color palette** — Colors across Hyprland, Waybar, Rofi, Kitty, SwayNC, wlogout, and Cava automatically adapt to your wallpaper via **wallust**.
- **Full Spanish UX** — Menus, notifications, quick settings, power menu, and interactive keybind cheat sheet localized into Spanish.
- **Modular Lua configuration** — Clean Hyprland setup written in Lua, managed via **GNU Stow** with automatic backups before linking.
- **Quickshell widgets** — Slanted carousel wallpaper picker and workspace overview built with **Quickshell**.
- **17 animation presets** — Switch on the fly between curated presets inspired by END-4, HyDE, ML4W, and Mahaveer.
- **Cohesive theming & animated login** — Colloid GTK, Tela Nord icons, Capitaine (`hyprcursor`) / Bibata cursors, 38 curated wallpapers, and optional animated **SDDM** (`qylock`) themes randomized on every boot.

---

## 📸 Showcase

<div align="center">

<p><strong>Quickshell Wallpaper Picker</strong></p>
<img src="docs/capturas/fondos.png" alt="Quickshell Wallpaper Picker" width="100%">

<br><br>

<table>
  <tr>
    <td align="center" width="50%">
      <strong>Rofi App Launcher</strong><br><br>
      <img src="docs/capturas/lanzador.png" alt="Rofi App Launcher" width="100%">
    </td>
    <td align="center" width="50%">
      <strong>Wlogout Power Menu</strong><br><br>
      <img src="docs/capturas/apagado.png" alt="Wlogout Power Menu" width="100%">
    </td>
  </tr>
</table>

</div>

---

## 🧩 Details

| Component | Software / Theme |
| :--- | :--- |
| **Distro** | Arch Linux & derivatives *(tested on [CachyOS](https://cachyos.org/))* |
| **Window Manager** | [Hyprland](https://hyprland.org/) *(configured in Lua)* |
| **Status Bar** | [Waybar](https://github.com/Alexays/Waybar) *(multiple styles & layouts)* |
| **App Launcher** | [Rofi](https://github.com/davatorium/rofi) |
| **Widgets & Overview** | [Quickshell](https://quickshell.outfoxxed.me/) *(workspace overview & wallpaper picker)* |
| **Terminal & Shell** | [Kitty](https://sw.kovidgoyal.net/kitty/) + [Zsh](https://www.zsh.org/) *(Oh My Zsh, autosuggestions, syntax highlighting)* |
| **Notifications** | [SwayNC](https://github.com/ErikReider/SwayNotificationCenter) |
| **Power & Lock** | [wlogout](https://github.com/ArtsyMacaw/wlogout) · [hyprlock](https://github.com/hyprwm/hyprlock) · [hypridle](https://github.com/hyprwm/hypridle) · [hyprsunset](https://github.com/hyprwm/hyprsunset) |
| **Wallpaper & Colors** | [awww](https://codeberg.org/LGFae/awww) + [wallust](https://codeberg.org/explosion-mental/wallust) *(38 wallpapers included)* |
| **GTK / Qt Themes** | [Colloid Teal Dark](https://github.com/vinceliuice/Colloid-gtk-theme) · Kvantum (`KvArcDark`) |
| **Icons & Cursor** | [Tela Nord Dark](https://github.com/vinceliuice/Tela-icon-theme) · Capitaine (`hyprcursor`) *(optional Bibata)* |
| **Display Manager** | [SDDM](https://github.com/sddm/sddm) + [qylock](https://github.com/Darkkal44/qylock) animated themes *(optional)* |
| **Fonts** | JetBrains Mono Nerd · Fantasque Nerd · Fira Code · Victor Mono · Inter · Font Awesome |
| **Optional Extras** | `fastfetch` · `btop` · `cava` · `yazi` · `thunar` · `mpv` · `blueman` · `nwg-displays` |

---

## 📦 Installation

> [!NOTE]
> Designed for **Arch Linux** and Arch-based distributions (tested on **CachyOS**). Make sure you have an AUR helper (`paru` or `yay`) installed, and **do not** run the installer as `root` or with `sudo`.

```bash
git clone https://github.com/emanuup/Copland-EH-dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

If you already have the dependencies installed and only want to back up and re-link the dotfiles with GNU Stow:

```bash
./install.sh --solo-enlaces
```

<details>
<summary><strong>What does <code>./install.sh</code> do step by step?</strong></summary>

<br>

1. **Optional extras prompt** — Asks whether to install extras (`btop`, `cava`, `fastfetch`, `qalculate-gtk`, `mpv`, `thunar`, `blueman`, `nwg-displays`, etc.).
2. **Full system upgrade & packages** — Runs `paru -Syu --needed` (or `yay`) to update your system and install all required desktop packages and Nerd Fonts.
3. **Zsh & plugins** — Installs Oh My Zsh along with `zsh-autosuggestions` and `zsh-syntax-highlighting`.
4. **Themes, icons, cursors & wallpapers** — Installs Colloid GTK, Tela Nord icons, Capitaine `hyprcursor` themes, the `cursor-rice` helper, and copies 38 wallpapers into your Pictures folder.
5. **Safe backup & GNU Stow linking** — Moves any conflicting existing configs to `~/.respaldo-dotfiles/<timestamp>/` and symlinks the repo modules cleanly into `$HOME`.
6. **Wallpaper picker** — Downloads and sets up the Quickshell wallpaper picker.
7. **Interactive prompts** — Asks before installing the animated **SDDM** theme (backs up `/etc/sddm.conf`) and before switching your default shell to **Zsh**.

</details>

> [!IMPORTANT]
> **Keep the `~/dotfiles` directory after installing.** Your configuration files in `~/.config/` are symlinks pointing to this repository via GNU Stow.

---

## 🎨 Customization

### Monitors

Displays are detected automatically out of the box. To define your own layout, create `~/.config/hypr/monitors_local.lua` *(ignored by git)*:

```lua
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1.2 })
```

### Cursor Switcher

Switch cursor themes across Hyprland, GTK, and XWayland at any time using the installed `cursor-rice` command:

```bash
cursor-rice capitaine        # Capitaine Dark (default)
cursor-rice capitaine-white  # Capitaine Light
cursor-rice bibata           # Bibata Modern Ice (install first with: bash themes/install.sh --bibata)
```

### Animated SDDM Login

If you enable SDDM during setup (or run `bash sddm/install.sh` later), four animated `qylock` themes (`pixel-night-city`, `pixel-rainyroom`, `pixel-skyscrapers`, `pixel-sakura`) are installed alongside a systemd drop-in that picks a random theme on every boot.

---

## ⚡ Keybinds

### Essentials

| Shortcut | Action |
| :--- | :--- |
| <kbd>Super</kbd> + <kbd>D</kbd> | App launcher (Rofi) |
| <kbd>Super</kbd> + <kbd>Enter</kbd> | Terminal (Kitty) |
| <kbd>Super</kbd> + <kbd>A</kbd> | Workspace overview (Quickshell) |
| <kbd>Super</kbd> + <kbd>W</kbd> | Wallpaper picker (Quickshell) |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>W</kbd> | Wallpaper effects |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>A</kbd> | Animation presets (17 presets) |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>E</kbd> | Quick settings menu |
| <kbd>Super</kbd> + <kbd>Alt</kbd> + <kbd>L</kbd> | Toggle `dwindle` / `master` layout |
| <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>P</kbd> | Power menu (wlogout) |
| <kbd>Super</kbd> + <kbd>H</kbd> | Full interactive cheat sheet |

<details>
<summary><strong>More shortcuts (windows, screenshots, Waybar & utilities)</strong></summary>

<br>

| Shortcut | Action |
| :--- | :--- |
| <kbd>Super</kbd> + <kbd>Q</kbd> | Close active window |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>Q</kbd> | Force-kill active process |
| <kbd>Super</kbd> + <kbd>Space</kbd> | Toggle floating window |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>F</kbd> | Fullscreen |
| <kbd>Super</kbd> + <kbd>E</kbd> | File manager |
| <kbd>Super</kbd> + <kbd>B</kbd> | Default web browser |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>N</kbd> | Toggle notification center (SwayNC) |
| <kbd>Super</kbd> + <kbd>Alt</kbd> + <kbd>V</kbd> | Clipboard history (cliphist) |
| <kbd>Super</kbd> + <kbd>N</kbd> | Toggle night light (hyprsunset) |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>G</kbd> | Toggle Game Mode |
| <kbd>Super</kbd> + <kbd>Ctrl</kbd> + <kbd>B</kbd> | Switch Waybar style |
| <kbd>Super</kbd> + <kbd>Alt</kbd> + <kbd>B</kbd> | Switch Waybar layout |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>S</kbd> | Area screenshot + Swappy editor |
| <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>W</kbd> | Random wallpaper |
| <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>L</kbd> | Lock screen (hyprlock) |

</details>

---

## 📁 Repository Structure

<details>
<summary><strong>View Stow modules & directory layout</strong></summary>

```text
Copland-EH-dotfiles/
├── install.sh           # Interactive Arch/CachyOS installer & Stow linker
├── hypr/                # Hyprland Lua config, scripts, 17 animations, hyprlock & hypridle
├── waybar/              # Waybar styles and layouts
├── rofi/                # Rofi launcher, menus & dynamic wallust themes
├── quickshell/          # Workspace overview & Quickshell config
├── kitty/               # Kitty terminal config
├── swaync/              # SwayNC notification center config
├── wlogout/             # Translucent power menu
├── wallust/             # Dynamic color generation templates
├── gtk/ & qt/           # GTK 3/4, Kvantum, qt5ct & qt6ct configs
├── zsh/                 # .zshrc with Oh My Zsh setup
├── btop/, cava/, fastfetch/  # Optional terminal eyecandy configs
├── sddm/                # Animated qylock SDDM installer + random-theme service
├── themes/              # Colloid GTK, Tela icons, hyprcursor & cursor-rice switcher
├── wallpicker/          # Quickshell wallpaper picker installer
└── wallpapers/          # 38 curated wallpapers
```

</details>

---

## 🙏 Credits

- **[JaKooLit](https://github.com/JaKooLit/Hyprland-Dots)** — Base dotfiles, scripts, and workspace overview integration
- **[Shanu-Kumawat](https://github.com/Shanu-Kumawat/quickshell-overview)** — Original Quickshell workspace overview
- **[vladimir2090](https://github.com/vladimir2090/WallpaperPicker-Arch-Matugen)** — Quickshell wallpaper picker *(downloaded during install)*
- **[Darkkal44](https://github.com/Darkkal44/qylock)** — Animated `qylock` SDDM themes
- **[end-4](https://github.com/end-4/dots-hyprland)**, **[prasanthrangan](https://github.com/prasanthrangan/hyprdots)**, **[mylinuxforwork](https://github.com/mylinuxforwork/dotfiles)**, **[mahaveergurjar](https://github.com/mahaveergurjar)** — Hyprland animation presets
- **[vinceliuice](https://github.com/vinceliuice)** — Colloid GTK theme and Tela icon theme

*All wallpapers belong to their respective authors.*

---

## ⭐ Star History

<div align="center">
  <a href="https://www.star-history.com/#emanuup/Copland-EH-dotfiles&Date">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=emanuup/Copland-EH-dotfiles&type=Date&theme=dark" />
      <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=emanuup/Copland-EH-dotfiles&type=Date" />
      <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=emanuup/Copland-EH-dotfiles&type=Date" width="100%" />
    </picture>
  </a>
</div>

---

## 📄 License

Licensed under **GPL-3.0** — see [LICENSE](LICENSE) for details. Third-party components retain their respective licenses.

<div align="center">
  <br>
  <sub>If you like this setup, consider leaving a ⭐ on the repo!</sub>
  <br><br>
  <a href="#copland-eh-dotfiles">⬆ Back to top</a>
</div>
