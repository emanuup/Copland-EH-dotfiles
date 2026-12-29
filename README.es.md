# Copland-EH-dotfiles

**[English](README.md)**

Un escritorio Hyprland para distros basadas en Arch, configurado en Lua y en español. Los colores siguen a tu fondo de pantalla.

![Escritorio](docs/capturas/escritorio.png)

![Lanzador](docs/capturas/lanzador.png)

![Selector de fondos](docs/capturas/fondos.png)

![Vista general](docs/capturas/vista-general.png)

![Menú de apagado](docs/capturas/apagado.png)

## Qué incluye

- Menús, notificaciones y hoja de atajos en español
- Colores generados a partir del fondo (wallust)
- 17 animaciones para elegir
- Vista general y selector de fondos (Quickshell)
- Login animado en SDDM con tema aleatorio al arrancar (opcional)
- Temas GTK, Qt, iconos y cursor

| | |
|---|---|
| Gestor de ventanas | Hyprland |
| Barra | Waybar |
| Lanzador | Rofi |
| Terminal | Kitty + Zsh |
| Notificaciones | SwayNC |
| Fondos | awww |

## Instalación

Probado en CachyOS. Necesitas un sistema basado en Arch con `paru` o `yay`.

```bash
git clone https://github.com/emanuup/Copland-EH-dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Qué hace el instalador:

- **Actualiza todo tu sistema** (`-Syu`) e instala los paquetes que necesita el escritorio
- Instala Oh My Zsh, temas, iconos, cursor y fondos
- Mueve tu configuración anterior a `~/.respaldo-dotfiles/` y enlaza la nueva con GNU Stow
- Pregunta antes de tocar SDDM o cambiar tu shell

No borres la carpeta clonada: tu configuración son enlaces a ella.

## Monitores

Las pantallas se configuran solas. Para tu propia distribución, crea `~/.config/hypr/monitors_local.lua` (git lo ignora):

```lua
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1.2 })
```

## Atajos

| Teclas | Acción |
|---|---|
| SUPER + D | Lanzador de aplicaciones |
| SUPER + Enter | Terminal |
| SUPER + A | Vista general |
| SUPER + W | Selector de fondos |
| SUPER + SHIFT + W | Efectos de fondo |
| SUPER + SHIFT + A | Animaciones |
| SUPER + SHIFT + E | Ajustes rápidos |
| SUPER + ALT + L | Cambiar dwindle / master |
| CTRL + ALT + P | Menú de apagado |
| SUPER + H | Hoja de atajos completa |

## Créditos

- [JaKooLit](https://github.com/JaKooLit/Hyprland-Dots): dotfiles base y vista general
- [Shanu-Kumawat](https://github.com/Shanu-Kumawat/quickshell-overview): vista general de Quickshell original
- [vladimir2090](https://github.com/vladimir2090/WallpaperPicker-Arch-Matugen): selector de fondos (se descarga al instalar)
- [Darkkal44](https://github.com/Darkkal44/qylock): temas de SDDM qylock
- [end-4](https://github.com/end-4/dots-hyprland), [prasanthrangan](https://github.com/prasanthrangan/hyprdots), [mylinuxforwork](https://github.com/mylinuxforwork/dotfiles), [mahaveergurjar](https://github.com/mahaveergurjar): animaciones
- [vinceliuice](https://github.com/vinceliuice): tema GTK Colloid e iconos Tela

Los fondos de pantalla pertenecen a sus respectivos autores.

## Licencia

GPL-3.0, ver [LICENSE](LICENSE). Los componentes de terceros conservan sus propias condiciones.
