# Copland-EH-dotfiles

Hyprland dotfiles for CachyOS, translated into Spanish and customized.
Based on [JaKooLit's Hyprland-Dots](https://github.com/JaKooLit/Hyprland-Dots).

Spanish version: [README.es.md](README.es.md)

> **Work in progress.** This is not an installer yet.

## What's inside

- `hypr/` – Hyprland configuration and scripts, translated into Spanish.
- `rofi/` – Rofi themes and menus (translation in progress).

The layout follows the GNU Stow convention: `hypr/.config/hypr` maps to `~/.config/hypr`.

## Status

- Tested on CachyOS with Hyprland 0.56.
- Migrating the configuration from hyprlang (`.conf`) to Lua. The tag `antes-de-lua` marks the last state before the migration.
- Planned: animated SDDM login themes with a random pick at boot, Qt/GTK theming, a Stow setup and an installer.

## Manual install

Back up your `~/.config/hypr` and `~/.config/rofi` first, then copy the folders from `hypr/.config` and `rofi/.config`. Some scripts expect tools such as `awww`, `wallust`, `waybar` and `swaync` to be installed.

## Credits

- [JaKooLit](https://github.com/JaKooLit/Hyprland-Dots) – original Hyprland dotfiles.
- [qylock](https://github.com/Darkkal44/qylock) by Darkkal44 – SDDM themes (planned, not included in this repo).

## License

GPL-3.0. See [LICENSE](LICENSE).
