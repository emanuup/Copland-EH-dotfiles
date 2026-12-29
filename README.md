# Copland-EH-dotfiles

**[Español](README.es.md)**

A Hyprland desktop for Arch-based distros, configured in Lua and translated into Spanish. Colors follow your wallpaper.

![Desktop](docs/capturas/escritorio.png)

![Launcher](docs/capturas/lanzador.png)

![Wallpaper picker](docs/capturas/fondos.png)

![Overview](docs/capturas/vista-general.png)

![Power menu](docs/capturas/apagado.png)

## Features

- Spanish menus, notifications and cheat sheet
- Colors generated from the wallpaper (wallust)
- 17 selectable animation presets
- Workspace overview and wallpaper picker (Quickshell)
- Animated SDDM login with a random theme at boot (optional)
- GTK, Qt, icon and cursor themes

| | |
|---|---|
| Window manager | Hyprland |
| Bar | Waybar |
| Launcher | Rofi |
| Terminal | Kitty + Zsh |
| Notifications | SwayNC |
| Wallpaper | awww |

## Install

Tested on CachyOS. You need an Arch-based system with `paru` or `yay`.

```bash
git clone https://github.com/emanuup/Copland-EH-dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

What the installer does:

- **Upgrades your whole system** (`-Syu`) and installs the packages the desktop needs
- Installs Oh My Zsh, themes, icons, cursor and wallpapers
- Moves your previous configs to `~/.respaldo-dotfiles/` and links the new ones with GNU Stow
- Asks before touching SDDM or changing your shell

Keep the cloned folder: your configs are links to it.

## Monitors

Screens are configured automatically. For your own layout, create `~/.config/hypr/monitors_local.lua` (not tracked by git):

```lua
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1.2 })
```

## Keybinds

| Keys | Action |
|---|---|
| SUPER + D | App launcher |
| SUPER + Enter | Terminal |
| SUPER + A | Workspace overview |
| SUPER + W | Wallpaper picker |
| SUPER + SHIFT + W | Wallpaper effects |
| SUPER + SHIFT + A | Animation presets |
| SUPER + SHIFT + E | Quick settings |
| SUPER + ALT + L | Toggle dwindle / master |
| CTRL + ALT + P | Power menu |
| SUPER + H | Full cheat sheet |

## Credits

- [JaKooLit](https://github.com/JaKooLit/Hyprland-Dots): base dotfiles and workspace overview
- [Shanu-Kumawat](https://github.com/Shanu-Kumawat/quickshell-overview): original Quickshell overview
- [vladimir2090](https://github.com/vladimir2090/WallpaperPicker-Arch-Matugen): wallpaper picker (downloaded at install time)
- [Darkkal44](https://github.com/Darkkal44/qylock): qylock SDDM themes
- [end-4](https://github.com/end-4/dots-hyprland), [prasanthrangan](https://github.com/prasanthrangan/hyprdots), [mylinuxforwork](https://github.com/mylinuxforwork/dotfiles), [mahaveergurjar](https://github.com/mahaveergurjar): animation presets
- [vinceliuice](https://github.com/vinceliuice): Colloid GTK theme and Tela icons

Wallpapers belong to their respective authors.

## License

GPL-3.0, see [LICENSE](LICENSE). Third-party components keep their own terms.
