<div align="center">

# Copland-EH-dotfiles

<p>
  <strong>Un escritorio Hyprland para distros basadas en Arch — configurado en Lua, completamente en español y con colores dinámicos según tu fondo de pantalla.</strong>
</p>

<p>
  <a href="README.md"><img src="https://img.shields.io/badge/Lang-English-5e9ca0?style=flat-square&labelColor=1b1918" alt="English"></a>
  <a href="README.es.md"><img src="https://img.shields.io/badge/Idioma-Espa%C3%B1ol-c48a5a?style=flat-square&labelColor=1b1918" alt="Español"></a>
</p>

<p>
  <img src="https://img.shields.io/badge/OS-Arch%20%2F%20CachyOS-7ea6c2?style=for-the-badge&logo=archlinux&logoColor=white&labelColor=1b1918" alt="Arch / CachyOS">
  <img src="https://img.shields.io/badge/WM-Hyprland-5e9ca0?style=for-the-badge&logo=hyprland&logoColor=white&labelColor=1b1918" alt="Hyprland">
  <img src="https://img.shields.io/badge/Config-Lua-7ea6c2?style=for-the-badge&logo=lua&logoColor=white&labelColor=1b1918" alt="Lua">
  <a href="https://github.com/emanuup/Copland-EH-dotfiles/stargazers"><img src="https://img.shields.io/github/stars/emanuup/Copland-EH-dotfiles?style=for-the-badge&logo=github&color=c48a5a&labelColor=1b1918" alt="Estrellas en GitHub"></a>
  <a href="https://github.com/emanuup/Copland-EH-dotfiles/commits/main"><img src="https://img.shields.io/github/last-commit/emanuup/Copland-EH-dotfiles?style=for-the-badge&logo=git&color=d48c9c&labelColor=1b1918" alt="Último commit"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/emanuup/Copland-EH-dotfiles?style=for-the-badge&color=8fa876&labelColor=1b1918" alt="Licencia"></a>
</p>

<p>
  <a href="#-capturas">Capturas</a> ·
  <a href="#-detalles-del-sistema">Detalles</a> ·
  <a href="#-instalación">Instalación</a> ·
  <a href="#-personalización">Personalización</a> ·
  <a href="#-atajos-de-teclado">Atajos</a> ·
  <a href="#-créditos">Créditos</a>
</p>

<br>

<img src="docs/capturas/escritorio.png" alt="Escritorio Hyprland Copland-EH" width="100%">

</div>

---

## ✨ Características

- **Paleta dinámica** — Los colores de Hyprland, Waybar, Rofi, Kitty, SwayNC, wlogout y Cava se generan automáticamente a partir de tu fondo de pantalla con **wallust**.
- **Experiencia 100 % en español** — Menús, notificaciones, ajustes rápidos, menú de apagado y hoja interactiva de atajos en español.
- **Configuración modular en Lua** — Entorno Hyprland organizado en Lua y gestionado con **GNU Stow**, con respaldo automático antes de enlazar.
- **Widgets con Quickshell** — Selector de fondos en carrusel inclinado y vista general de espacios de trabajo hechos en **Quickshell**.
- **17 perfiles de animaciones** — Cambia al instante entre animaciones inspiradas en END-4, HyDE, ML4W y Mahaveer.
- **Temas cohesivos y login animado** — Colloid GTK, iconos Tela Nord, cursores Capitaine (`hyprcursor`) / Bibata, 38 fondos incluidos y pantalla de inicio **SDDM** animada (`qylock`) con tema aleatorio en cada arranque (opcional).

---

## 📸 Capturas

<div align="center">

<p><strong>Selector de fondos (Quickshell)</strong></p>
<img src="docs/capturas/fondos.png" alt="Selector de fondos en Quickshell" width="100%">

<br><br>

<table>
  <tr>
    <td align="center" width="50%">
      <strong>Lanzador de aplicaciones (Rofi)</strong><br><br>
      <img src="docs/capturas/lanzador.png" alt="Lanzador Rofi" width="100%">
    </td>
    <td align="center" width="50%">
      <strong>Menú de apagado (Wlogout)</strong><br><br>
      <img src="docs/capturas/apagado.png" alt="Menú de apagado Wlogout" width="100%">
    </td>
  </tr>
</table>

</div>

---

## 🧩 Detalles del sistema

| Componente | Software / Tema |
| :--- | :--- |
| **Distro** | Arch Linux y derivadas *(probado en [CachyOS](https://cachyos.org/))* |
| **Gestor de ventanas** | [Hyprland](https://hyprland.org/) *(configurado en Lua)* |
| **Barra de estado** | [Waybar](https://github.com/Alexays/Waybar) *(múltiples estilos y diseños)* |
| **Lanzador de apps** | [Rofi](https://github.com/davatorium/rofi) |
| **Widgets y vista general** | [Quickshell](https://quickshell.outfoxxed.me/) *(vista general y selector de fondos)* |
| **Terminal y shell** | [Kitty](https://sw.kovidgoyal.net/kitty/) + [Zsh](https://www.zsh.org/) *(Oh My Zsh, autosugerencias y resaltado de sintaxis)* |
| **Notificaciones** | [SwayNC](https://github.com/ErikReider/SwayNotificationCenter) |
| **Apagado y bloqueo** | [wlogout](https://github.com/ArtsyMacaw/wlogout) · [hyprlock](https://github.com/hyprwm/hyprlock) · [hypridle](https://github.com/hyprwm/hypridle) · [hyprsunset](https://github.com/hyprwm/hyprsunset) |
| **Fondos y colores** | [awww](https://codeberg.org/LGFae/awww) + [wallust](https://codeberg.org/explosion-mental/wallust) *(38 fondos incluidos)* |
| **Temas GTK / Qt** | [Colloid Teal Dark](https://github.com/vinceliuice/Colloid-gtk-theme) · Kvantum (`KvArcDark`) |
| **Iconos y cursor** | [Tela Nord Dark](https://github.com/vinceliuice/Tela-icon-theme) · Capitaine (`hyprcursor`) *(Bibata opcional)* |
| **Gestor de sesión** | [SDDM](https://github.com/sddm/sddm) + temas animados [qylock](https://github.com/Darkkal44/qylock) *(opcional)* |
| **Fuentes** | JetBrains Mono Nerd · Fantasque Nerd · Fira Code · Victor Mono · Inter · Font Awesome |
| **Extras opcionales** | `fastfetch` · `btop` · `cava` · `yazi` · `thunar` · `mpv` · `blueman` · `nwg-displays` |

---

## 📦 Instalación

> [!NOTE]
> Pensado para **Arch Linux** y distros basadas en Arch (probado en **CachyOS**). Necesitas tener instalado `paru` o `yay` y **no** debes ejecutar el instalador con `sudo` ni como `root`.

```bash
git clone https://github.com/emanuup/Copland-EH-dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Si ya tienes los paquetes instalados y solo quieres respaldar tu configuración actual y volver a enlazar los dotfiles con GNU Stow:

```bash
./install.sh --solo-enlaces
```

<details>
<summary><strong>¿Qué hace <code>./install.sh</code> paso a paso?</strong></summary>

<br>

1. **Pregunta por extras opcionales** — Te deja elegir si quieres instalar herramientas extra (`btop`, `cava`, `fastfetch`, `qalculate-gtk`, `mpv`, `thunar`, `blueman`, `nwg-displays`, etc.).
2. **Actualización y paquetes** — Ejecuta `paru -Syu --needed` (o `yay`) para actualizar el sistema e instalar todo lo necesario para el escritorio y las Nerd Fonts.
3. **Zsh y plugins** — Instala Oh My Zsh junto con `zsh-autosuggestions` y `zsh-syntax-highlighting`.
4. **Temas, iconos, cursores y fondos** — Instala Colloid GTK, iconos Tela Nord, cursores Capitaine en formato `hyprcursor`, el comando `cursor-rice` y copia 38 fondos en tu carpeta de Imágenes.
5. **Respaldo seguro y enlaces con GNU Stow** — Mueve tu configuración previa a `~/.respaldo-dotfiles/<fecha>/` y enlaza limpiamente los módulos del repositorio en `$HOME`.
6. **Selector de fondos** — Descarga y configura el selector de fondos en Quickshell.
7. **Preguntas interactivas** — Te pregunta antes de instalar el login animado de **SDDM** (respaldando `/etc/sddm.conf`) y antes de cambiar tu shell por defecto a **Zsh**.

</details>

> [!IMPORTANT]
> **No borres la carpeta `~/dotfiles` después de instalar.** Tus configuraciones en `~/.config/` son enlaces simbólicos creados por GNU Stow que apuntan a este repositorio.

---

## 🎨 Personalización

### Monitores

Las pantallas se detectan y configuran solas. Para definir tu propia distribución, crea `~/.config/hypr/monitors_local.lua` *(git lo ignora)*:

```lua
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1.2 })
```

### Cambiar de cursor

Puedes cambiar el tema de cursor en Hyprland, GTK y XWayland en cualquier momento con el comando `cursor-rice`:

```bash
cursor-rice capitaine        # Capitaine Oscuro (por defecto)
cursor-rice capitaine-white  # Capitaine Claro
cursor-rice bibata           # Bibata Modern Ice (instálalo antes con: bash themes/install.sh --bibata)
```

### Login animado en SDDM

Si activas SDDM durante la instalación (o ejecutas `bash sddm/install.sh` después), se instalan 4 temas animados de `qylock` (`pixel-night-city`, `pixel-rainyroom`, `pixel-skyscrapers`, `pixel-sakura`) junto con un servicio de systemd que elige uno al azar en cada arranque.

---

## ⚡ Atajos de teclado

### Principales

| Atajo | Acción |
| :--- | :--- |
| <kbd>Super</kbd> + <kbd>D</kbd> | Lanzador de aplicaciones (Rofi) |
| <kbd>Super</kbd> + <kbd>Enter</kbd> | Terminal (Kitty) |
| <kbd>Super</kbd> + <kbd>A</kbd> | Vista general de workspaces (Quickshell) |
| <kbd>Super</kbd> + <kbd>W</kbd> | Selector de fondos (Quickshell) |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>W</kbd> | Efectos de fondo |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>A</kbd> | Selector de animaciones (17 perfiles) |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>E</kbd> | Menú de ajustes rápidos |
| <kbd>Super</kbd> + <kbd>Alt</kbd> + <kbd>L</kbd> | Alternar diseño `dwindle` / `master` |
| <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>P</kbd> | Menú de apagado (wlogout) |
| <kbd>Super</kbd> + <kbd>H</kbd> | Hoja completa de atajos |

<details>
<summary><strong>Más atajos (ventanas, capturas, Waybar y utilidades)</strong></summary>

<br>

| Atajo | Acción |
| :--- | :--- |
| <kbd>Super</kbd> + <kbd>Q</kbd> | Cerrar ventana activa |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>Q</kbd> | Matar proceso activo |
| <kbd>Super</kbd> + <kbd>Space</kbd> | Alternar ventana flotante |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>F</kbd> | Pantalla completa |
| <kbd>Super</kbd> + <kbd>E</kbd> | Gestor de archivos |
| <kbd>Super</kbd> + <kbd>B</kbd> | Navegador web por defecto |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>N</kbd> | Abrir centro de notificaciones (SwayNC) |
| <kbd>Super</kbd> + <kbd>Alt</kbd> + <kbd>V</kbd> | Historial del portapapeles (cliphist) |
| <kbd>Super</kbd> + <kbd>N</kbd> | Alternar luz nocturna (hyprsunset) |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>G</kbd> | Alternar Modo Juego |
| <kbd>Super</kbd> + <kbd>Ctrl</kbd> + <kbd>B</kbd> | Cambiar estilo de Waybar |
| <kbd>Super</kbd> + <kbd>Alt</kbd> + <kbd>B</kbd> | Cambiar diseño de Waybar |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>S</kbd> | Captura de área + editor Swappy |
| <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>W</kbd> | Fondo de pantalla aleatorio |
| <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>L</kbd> | Bloquear pantalla (hyprlock) |

</details>

---

## 📁 Estructura del repositorio

<details>
<summary><strong>Ver módulos de Stow y organización de carpetas</strong></summary>

```text
Copland-EH-dotfiles/
├── install.sh           # Instalador interactivo para Arch/CachyOS y enlazado con Stow
├── hypr/                # Configuración en Lua de Hyprland, scripts, 17 animaciones, hyprlock y hypridle
├── waybar/              # Estilos y diseños de Waybar
├── rofi/                # Lanzador Rofi, menús y temas dinámicos de wallust
├── quickshell/          # Vista general y configuración de Quickshell
├── kitty/               # Configuración de Kitty
├── swaync/              # Centro de notificaciones SwayNC
├── wlogout/             # Menú de apagado translúcido
├── wallust/             # Plantillas para generación dinámica de colores
├── gtk/ y qt/           # Configuración de GTK 3/4, Kvantum, qt5ct y qt6ct
├── zsh/                 # .zshrc con configuración de Oh My Zsh
├── btop/, cava/, fastfetch/  # Configuraciones opcionales para la terminal
├── sddm/                # Instalador de SDDM con qylock y servicio de tema aleatorio
├── themes/              # Instalador de Colloid GTK, Tela Nord, hyprcursor y cursor-rice
├── wallpicker/          # Instalador del selector de fondos en Quickshell
└── wallpapers/          # 38 fondos de pantalla incluidos
```

</details>

---

## 🙏 Créditos

- **[JaKooLit](https://github.com/JaKooLit/Hyprland-Dots)** — Dotfiles base, scripts e integración de la vista general
- **[Shanu-Kumawat](https://github.com/Shanu-Kumawat/quickshell-overview)** — Vista general original de Quickshell
- **[vladimir2090](https://github.com/vladimir2090/WallpaperPicker-Arch-Matugen)** — Selector de fondos en Quickshell *(se descarga al instalar)*
- **[Darkkal44](https://github.com/Darkkal44/qylock)** — Temas animados `qylock` para SDDM
- **[end-4](https://github.com/end-4/dots-hyprland)**, **[prasanthrangan](https://github.com/prasanthrangan/hyprdots)**, **[mylinuxforwork](https://github.com/mylinuxforwork/dotfiles)**, **[mahaveergurjar](https://github.com/mahaveergurjar)** — Perfiles de animaciones de Hyprland
- **[vinceliuice](https://github.com/vinceliuice)** — Tema GTK Colloid e iconos Tela

*Los fondos de pantalla pertenecen a sus respectivos autores.*

---

## ⭐ Historial de estrellas

<div align="center">
  <a href="https://www.star-history.com/#emanuup/Copland-EH-dotfiles&Date">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=emanuup/Copland-EH-dotfiles&type=Date&theme=dark" />
      <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=emanuup/Copland-EH-dotfiles&type=Date" />
      <img alt="Gráfico de historial de estrellas" src="https://api.star-history.com/svg?repos=emanuup/Copland-EH-dotfiles&type=Date" width="100%" />
    </picture>
  </a>
</div>

---

## 📄 Licencia

Licenciado bajo **GPL-3.0** — ver [LICENSE](LICENSE) para más detalles. Los componentes de terceros conservan sus propias licencias.

<div align="center">
  <br>
  <sub>Si te gustó este rice, ¡deja una ⭐ en el repositorio!</sub>
  <br><br>
  <a href="#copland-eh-dotfiles">⬆ Volver arriba</a>
</div>
